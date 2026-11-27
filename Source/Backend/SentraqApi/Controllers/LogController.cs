// #######################################################################################
// Sentraq Plattform
// Copyright (c) 2026, Stefan Watermann, Watermann IT, Germany (www.watermann-it.de)
// Licensed under the GPL 3.0 license. See LICENSE file in the project root for details.
// #######################################################################################
using Microsoft.AspNetCore.Mvc;
using SentraqApi.Attributes;
using SentraqCommon.Extensions;
using SentraqCommon.Services;
using SentraqModels.Mapper;
using Api = SentraqModels.Api;

namespace SentraqApi.Controllers;

/// <summary>
/// Provides information from the Log table.
/// </summary>
[ApiController]
[RequireAuthorizationKey]
[Route("api/log")]
public class LogController(
    LogService logService) : ControllerBase
{
    [HttpGet("")]
    public IEnumerable<Api.Log> GetLast100()
    {
        var logs = logService.GetLast100()
            .Select(e => LogMapper.Map(e));
        return logs;
    }
    
    [HttpGet("{evnt}")]
    public IEnumerable<Api.Log> GetLast100(string evnt)
    {
        var filter = $"%{evnt.Sanitize(60)}%";
        
        var logs = logService.GetLast100(filter)
            .Select(e => LogMapper.Map(e));
        
        return logs;
    }
}