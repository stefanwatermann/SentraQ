// #######################################################################################
// Sentraq Plattform
// Copyright (c) 2026, Stefan Watermann, Watermann IT, Germany (www.watermann-it.de)
// Licensed under the GPL 3.0 license. See LICENSE file in the project root for details.
// #######################################################################################
using System.Text.Json;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Mvc;
using SentraqApi.Attributes;
using SentraqCommon.Extensions;
using SentraqCommon.Services;
using SentraqModels.Mapper;
using Api = SentraqModels.Api;

namespace SentraqApi.Controllers;

/// <summary>
/// Controller for access to Stations.
/// Used by the regular Frontend UI.
/// Shall not contain management-api code.
/// </summary>
/// <param name="logger"></param>
/// <param name="stationService"></param>
[ApiController]
[RequireAuthorizationKey]
[Route("api/station")]
public class StationController(
    ILogger<StationController> logger,
    StationService stationService,
    ComponentService componentService) : ControllerBase
{
    /// <summary>
    /// Returns a list of all stations from StationView (vStation).
    /// </summary>
    /// <returns>List of stations, without non-visible (visible=false)</returns>
    [HttpGet("")]
    public IEnumerable<Api.Station?> Get()
    {
        logger.LogInformation("Get stations from StationView");

        return stationService
            .GetStationsView()
            .Select(StationMapper.Map)
            .ToList();
    }
    
    /// <summary>
    /// Returns the station object of the given Uid, from StationView (vStation).
    /// </summary>
    /// <param name="stationUid"></param>
    /// <returns></returns>
    [HttpGet("{stationUid}")]
    public Api.Station? GetStation(string stationUid)
    {
        var uid = stationUid.Sanitize(36);
        
        logger.LogInformation("Get station {stationUid}", uid);
        
        return StationMapper.Map(stationService.GetStationView(uid));
    }

    /// <summary>
    /// Returns all components of the specified station, from ComponentsView (vComponentList).
    /// </summary>
    /// <param name="stationUid">Uid of station</param>
    /// <returns>List of components</returns>
    [HttpGet("{stationUid}/components/")]
    public IEnumerable<Api.Component> GetComponents(string stationUid)
    {
        logger.LogInformation($"Getting components for station {stationUid.Sanitize(36)}");

        var components = componentService.GetComponentsView(stationUid.Sanitize(36));

        var r = components
            .Select(ComponentMapper.Map)
            .ToList();

        return r;
    }
    
    /// <summary>
    /// Clear active alert of the given station.
    /// </summary>
    /// <param name="uid"></param>
    [HttpPost("{uid}/clearAlert")]
    public void ClearAlert(string uid)
    {
        var json = Request.ReadFromJsonAsync<JsonElement>().Result;
        var user= json.GetString("user") ?? "unbekannt";
        stationService.ClearAlert(uid, user);
    }
    
    [HttpPost("{uid}/startMaintenance")]
    public void StartMaintenanceMode(string uid, [FromHeader(Name = "X-LOGIN")] string changedBy)
    {
        stationService.SetMaintenanceMode(uid, DateTime.Now, changedBy);
    }
    
    [HttpPost("{uid}/endMaintenance")]
    public void EndMaintenanceMode(string uid, [FromHeader(Name = "X-LOGIN")] string changedBy)
    {
        stationService.SetMaintenanceMode(uid, null, changedBy);
    }
}