// #######################################################################################
// Sentraq Plattform
// Copyright (c) 2026, Stefan Watermann, Watermann IT, Germany (www.watermann-it.de)
// Licensed under the GPL 3.0 license. See LICENSE file in the project root for details.
// #######################################################################################

using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;
using SentraqCommon.Context;
using SentraqCommon.Extensions;
using SentraqModels.Data;

namespace SentraqCommon.Services;

/// <summary>
/// Manages business related log messages, written to database table Log.
/// Traditional logging messages (error, warning, info, etc.) are handled
/// by regular dotnet logging and not written into the Log table.
/// </summary>
/// <param name="logger"></param>
public class LogService(
    ILogger<LogService> logger,
    IDbContextFactory<DatabaseContext> dbContextFactory)
{
    public enum Severity
    {
        Info,
        Warning,
        Error
    }

    public enum Event
    {
        UserLogon,
        UserPasswordResetRequested,
        UserPasswordChanged,
        UserPasskeyRequested,
        UserPasskeyChanged,
        UserChanged,
        UserRemoved,
        StationChanged,
        StationRemoved,
        StationMaintenanceStarted,
        StationMaintenanceStopped,
        ComponentChanged,
        ComponentRemoved,
        ComponentValueSet,
        AlertAction,
        ActorCounterRestart,
        DataExportRequested,
        CounterChanged,
        CounterRemoved
    }
    
    public IEnumerable<Log> GetLast100()
    {
        using var dbContext = dbContextFactory.CreateDbContext();
        var logs = dbContext
            .Logs
            .AsNoTracking()
            .OrderByDescending(e => e.Id)
            .Take(100)
            .ToList();
        return logs;
    }
    
    public IEnumerable<Log> GetLast100(string filter)
    {
        using var dbContext = dbContextFactory.CreateDbContext();
        var logs = dbContext
            .Logs
            .FromSql($"SELECT * FROM public.\"Log\" WHERE \"Event\" like {filter}")
            .AsNoTracking()
            .OrderByDescending(e => e.Id)
            .Take(100)
            .ToList();
        return logs;
    }
    
    public void AddInfo(Event evt, string msg = "")
    {
        Add(evt, Severity.Info, msg);
    }
    
    public void Add(Event evt, Severity svt = Severity.Info, string msg = "")
    {
        var safeMsg = msg.Sanitize(1000);
        
        var log = new Log()
        {
            LogTs = DateTime.Now,
            Severity = TranslateSeverity(svt),
            Event = TranslateEvent(evt),
            Message = safeMsg
        };
        
        using var dbContext = dbContextFactory.CreateDbContext();
        dbContext.Logs.Add(log);
        dbContext.SaveChanges();
        
        logger.LogInformation("LogService: message added: {evt}, {msg}", evt, safeMsg);
    }

    private static string TranslateSeverity(Severity severity)
    {
        var s = Enum.GetName(severity) ?? string.Empty;
        return s[0].ToString();
    }

    private static string TranslateEvent(Event evt)
    {
        var elems = Enum.GetName(evt).SplitCamelCase();
        if (elems.Length > 2)
            return $"{elems[0]}:{elems[1]}:{string.Join("", elems[2..])}";
        else if (elems.Length == 2)
            return $"{elems[0]}:{elems[1]}";
        else if (elems.Length == 1)
            return $"{elems[0]}";
        else
            return "unknown";
    }
}