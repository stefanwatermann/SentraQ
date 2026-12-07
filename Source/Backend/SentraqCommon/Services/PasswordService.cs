// #######################################################################################
// Sentraq Plattform
// Copyright (c) 2026, Stefan Watermann, Watermann IT, Germany (www.watermann-it.de)
// Licensed under the GPL 3.0 license. See LICENSE file in the project root for details.
// #######################################################################################
using System.Security.Cryptography;
using System.Text;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;
using SentraqCommon.Context;
using SentraqCommon.Exceptions;
using Data = SentraqModels.Data;

namespace SentraqCommon.Services;

/// <summary>
/// Handles password management requests, like password-reset or passkey requests.
/// </summary>
/// <param name="logger"></param>
/// <param name="logService"></param>
/// <param name="mailService"></param>
/// <param name="settings"></param>
public class PasswordService(
        ILogger<PasswordService> logger,
        IDbContextFactory<DatabaseContext> dbContextFactory,
        LogService logService,
        MailService mailService,
        SettingService settings)
{
    public void RequestPasskey(string login)
    {
        var user = GetUserByLogin(login);
        
        var code = CreateResetCode();
        var link = settings.PasskeyRequestFrontendUrl.Replace("{requestCode}", code[8..]);
        
        var body = settings.PasskeyRequestMailBody
            .Replace("{PasskeyLink}", link)
            .Replace("{PasskeyCode}", $"{code[..4]}-{code[4..8]}")
            .Replace("{PasswordResetCodeLifetimeMinutes}", Convert.ToString(settings.PasswordResetCodeLifetimeMinutes));
        
        _ = mailService.SendAsync(user.Email, settings.PasskeyRequestMailSubject, body);

        user.PasskeyRequestCode = code;
        user.PasskeyRequestTs = DateTime.Now;
        
        logService.Add(LogService.Event.UserPasskeyRequested);
    }
    
    public void RequestPasswordReset(string login)
    {
        var user = GetUserByLogin(login);
        
        var resetCode = CreateResetCode();
        var resetLink = settings.PasswordResetFrontendUrl.Replace("{resetCode}", resetCode[8..]);
        
        var body = settings.PasswordResetMailBody
            .Replace("{PasswordResetLink}", resetLink)
            .Replace("{PasswordResetCode}", $"{resetCode[..4]}-{resetCode[4..8]}")
            .Replace("{PasswordResetCodeLifetimeMinutes}", Convert.ToString(settings.PasswordResetCodeLifetimeMinutes));
        
        _ = mailService.SendAsync(user.Email, settings.PasswordResetMailSubject, body);

        user.PasswordResetCode = resetCode;
        user.PasswordResetTs = DateTime.Now;
        
        logService.Add(LogService.Event.UserPasswordResetRequested);
    }

    public void SetNewPassword(string login, string pwdHash)
    {
        var user = GetUserByLogin(login);

        user.PasswordResetTs = null;
        user.PasswordResetCode = null;
        user.Hash = pwdHash;
        
        logService.Add(LogService.Event.UserPasswordChanged);
        
        logger.LogInformation("Passwort geändert für Login {login}", login);
    }
    
    public void SetNewPasskey(string login, string passkeyHash)
    {
        var user = GetUserByLogin(login);

        user.PasskeyRequestTs = null;
        user.PasskeyRequestCode = null;
        user.PasskeyIdent = passkeyHash;
        
        logService.Add(LogService.Event.UserPasskeyChanged);
        
        logger.LogInformation("Passkey geändert für Login {login}", login);
    }
    
    public Data.User GetUserByPasskeyRequestCode(string code)
    {
        if (string.IsNullOrWhiteSpace(code))
            throw new ArgumentNullException(nameof(code));
        
        using var dbContext = dbContextFactory.CreateDbContext();
        
        var user = dbContext
            .Users
            .FirstOrDefault(u => u.PasskeyRequestCode == code);
        
        if (user == null)
            throw new KeyNotFoundException($"Passkey request-code '{code}' not found.");
        
        if (string.IsNullOrWhiteSpace(user.PasskeyRequestCode) || 
            user.PasskeyRequestTs < DateTime.Now.AddMinutes(-settings.PasswordResetCodeLifetimeMinutes) ||
            user.PasskeyRequestCode != code)
            throw new PasskeyRequestCodeInvalidOrExpiredException();
        
        return user;
    }

    public Data.User GetUserByPasswordResetCode(string code)
    {
        if (string.IsNullOrWhiteSpace(code))
            throw new ArgumentNullException(nameof(code));
        
        using var dbContext = dbContextFactory.CreateDbContext();
        
        var user = dbContext
            .Users
            .FirstOrDefault(u => u.PasswordResetCode == code);
        
        if (user == null)
            throw new KeyNotFoundException("User '{code}' not found");
        
        if (string.IsNullOrWhiteSpace(user.PasswordResetCode) || 
            user.PasswordResetTs < DateTime.Now.AddMinutes(-settings.PasswordResetCodeLifetimeMinutes) ||
            user.PasswordResetCode != code)
            throw new PasswordResetCodeInvalidOrExpiredException();
        
        return user;
    }

    private Data.User GetUserByLogin(string login)
    {
        if (string.IsNullOrWhiteSpace(login))
            throw new ArgumentNullException(nameof(login));
        
        using var dbContext = dbContextFactory.CreateDbContext();
        
        var user = dbContext
            .Users
            .FirstOrDefault(u => u.Login == login);
        
        if (user == null)
            throw new KeyNotFoundException("Login '{code}' not found");
        
        return user;
    }
    private string CreateResetCode()
    {
        var b = Encoding.Default.GetBytes(settings.PasswordResetCodeSalt + DateTime.Now.ToString("yyyyMMddHHmmssfff"));
        var c = Convert.ToHexString(MD5.HashData(b));
        return c;
    }
}