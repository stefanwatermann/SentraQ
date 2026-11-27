// #######################################################################################
// Sentraq Plattform
// Copyright (c) 2026, Stefan Watermann, Watermann IT, Germany (www.watermann-it.de)
// Licensed under the GPL 3.0 license. See LICENSE file in the project root for details.
// #######################################################################################
using System.Text.Json.Nodes;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SentraqApi.Attributes;
using SentraqCommon.Context;
using SentraqCommon.Extensions;
using SentraqModels.Mapper;
using Api = SentraqModels.Api;

namespace SentraqApi.Controllers;

/// <summary>
/// Provides information from the Alert table.
/// Used by the Frontend to show or export alerts.
/// </summary>
/// <param name="dbContext"></param>
[ApiController]
[RequireAuthorizationKey]
[Route("api/alert")]
public class AlertController(
    DatabaseContext dbContext) : ControllerBase
{
    [HttpPost("")]
    public IQueryable<Api.Alert> Read([FromBody] JsonObject filter, [FromQuery] DateTime from, DateTime to)
    {
        var uids = filter.FirstOrDefault(j => j.Key == "uid").Value;
        var stationUids = uids == null ? Array.Empty<string>() : uids.ToString().Sanitize(5000).Split(',');
        
        var alerts = dbContext
            .AlertsView
            .Where(a => a.FirstEventTs >= from && a.FirstEventTs <= to && stationUids.Contains(a.StationUid))
            .AsNoTracking()
            .OrderByDescending(e => e.Id)
            .Select(e => AlertMapper.Map(e));
        
        return alerts;
    }
    
    [HttpGet("{stationUid}")]
    public IQueryable<Api.Alert> GetLast(string stationUid, [FromQuery] int take = 100)
    {
        var alerts = dbContext
            .AlertsView
            .Where(a => a.StationUid == stationUid.Sanitize(36))
            .AsNoTracking()
            .OrderByDescending(e => e.Id)
            .Take(take)
            .Select(e => AlertMapper.Map(e));
        
        return alerts;
    }
}