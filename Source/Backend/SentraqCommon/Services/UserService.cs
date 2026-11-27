// #######################################################################################
// Sentraq Plattform
// Copyright (c) 2026, Stefan Watermann, Watermann IT, Germany (www.watermann-it.de)
// Licensed under the GPL 3.0 license. See LICENSE file in the project root for details.
// #######################################################################################

using Microsoft.EntityFrameworkCore;
using SentraqCommon.Context;
using SentraqModels.Data;

namespace SentraqCommon.Services;

/// <summary>
/// Manage access to User data stored in table User.
/// </summary>
/// <param name="logService"></param>
public class UserService(
    LogService logService,
    IDbContextFactory<DatabaseContext> dbContextFactory)
{
    public IEnumerable<User> GetUsers()
    {
        using var dbContext = dbContextFactory.CreateDbContext();
        return dbContext
            .Users
            .Where(u => !u.Removed)
            .ToList();
    }

    public void LoggedOn(string login, string method)
    {
        logService.AddInfo(LogService.Event.UserLogon, $"{login} using {method}");
    }

    public void ThrowWhenChangedByUserNotAdmin(string changedBy)
    {
        using var dbContext = dbContextFactory.CreateDbContext();
        var user = dbContext
                       .Users
                       .SingleOrDefault(u => u.Login == changedBy && u.Role == "ADM") ??
                   throw new UnauthorizedAccessException(
                       $"ChangedBy user {changedBy} not found or does not have role ADM.");
    }
    
    /// <summary>
    /// Save the use to database.
    /// HINT: does not update the Hash value, since this can be update only by the PasswordRestService.
    /// </summary>
    /// <param name="user"></param>
    /// <param name="changedBy"></param>
    /// <exception cref="KeyNotFoundException"></exception>
    public void WriteUser(User user, string changedBy)
    {
        ThrowWhenChangedByUserNotAdmin(changedBy);

        using var dbContext = dbContextFactory.CreateDbContext();
        
        var existingUser = dbContext
                               .Users
                               .SingleOrDefault(u => u.Login == user.Login);

        if (existingUser != null)
        {
            // update existing user
            existingUser.Login = user.Login;
            existingUser.Name = user.Name;
            existingUser.Email = user.Email;
            existingUser.Role = user.Role;
            existingUser.Removed = false;
        }
        else
        {
            // add new user
            dbContext.Add(user);
        }
        
        dbContext.SaveChanges();
        
        logService.AddInfo(LogService.Event.UserChanged, $"User {user.Login} changed by {changedBy}.");
    }

    public void RemoveUser(string login, string changedBy)
    {
        ThrowWhenChangedByUserNotAdmin(changedBy);

        using var dbContext = dbContextFactory.CreateDbContext();
        
        var user = dbContext
                       .Users
                       .SingleOrDefault(u => u.Login == login) ??
                   throw new KeyNotFoundException($"User {login} not found.");

        user.Removed = true;
        
        dbContext.SaveChanges();
        
        logService.AddInfo(LogService.Event.UserRemoved, $"User {login} removed by {changedBy}.");
    }
}