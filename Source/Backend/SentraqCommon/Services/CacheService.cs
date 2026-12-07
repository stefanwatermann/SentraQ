// #######################################################################################
// Sentraq Plattform
// Copyright (c) 2026, Stefan Watermann, Watermann IT, Germany (www.watermann-it.de)
// Licensed under the GPL 3.0 license. See LICENSE file in the project root for details.
// #######################################################################################
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;
using SentraqCommon.Context;
using SentraqModels.Data;
using SentraqModels.Internal;
using SentraqModels.Mqtt;

namespace SentraqCommon.Services;

/// <summary>
/// Keeps components and counters in cache.
/// </summary>
/// <param name="logger"></param>
public class CacheService(
    ILogger<CacheService> logger,
    IDbContextFactory<DatabaseContext> dbContextFactory)
{
    private readonly Dictionary<string, int> _faultCounter = new();
    private List<Component> _knownComponents = [];
    private List<Counter> _knownCounters = [];
    private List<PayloadLastValueCache> _lastPayloadValueCache = [];

    // Cache Components, Counters and last Payloads of Components
    public void Init()
    {
        // read all components 
        InitComponentCache();

        // read all counter 
        InitCounterCache();
        
        // read last payloads
        InitLastPayloadValueCache();
        
        logger.LogInformation($"CacheService initialized for {_knownComponents.Count} components/payloads and {_knownCounters.Count} counters.");
    }
    
    // Reinit cached Components and Counters, but not Payloads (due to performance).
    public void ReInit()
    {
        // read all components 
        InitComponentCache();

        // read all counter 
        InitCounterCache();
        
        logger.LogInformation($"CacheService reinitialized for {_knownComponents.Count} components and {_knownCounters.Count} counters.");
    }

    public Component? GetComponent(MqttPayload payload)
    {
        return _knownComponents
            .FirstOrDefault(c => c.HardwareId == payload.Hid);
    }
    
    public Component? GetComponent(string hardwareId)
    {
        return _knownComponents
            .FirstOrDefault(c => c.HardwareId == hardwareId);
    }
    
    public bool ComponentExists(MqttPayload payload)
    {
        if (GetComponent(payload) != null)
            return true;
        
        logger.LogDebug("Payload invalid, unknown component hardware ID: {payload}", payload.Hid);
        return false;
    }
    
    public bool CounterExists(MqttPayload payload)
    {
        return GetCounter(payload) != null;
    }
    
    public Counter? GetCounter(MqttPayload payload)
    {
        return _knownCounters
            .FirstOrDefault(c => c.HardwareId == payload.Hid);
    }
    
    public Counter? GetCounter(string hardwareId)
    {
        return _knownCounters
            .FirstOrDefault(c => c.HardwareId == hardwareId);
    }

    public void SetFaultCounter(string hid, int value)
    {
        _faultCounter[hid] = value;
    }

    public int GetFaultCounter(string hid)
    {
        return _faultCounter.GetValueOrDefault(hid, 0);
    }

    public void SetLastPayloadValueCache(MqttPayload payload)
    {
        var cachedPayloadValue = _lastPayloadValueCache
            .FirstOrDefault(c => c.HardwareId == payload.Hid);
        
        if (cachedPayloadValue is null)
        {
            _lastPayloadValueCache.Add(new PayloadLastValueCache()
            {
                HardwareId = payload.Hid,
                LastPayload = Convert.ToString(payload.Value) ?? string.Empty,
                LastChangedTs = DateTime.Now
            });
        }
        else
        {
            cachedPayloadValue.LastPayload = Convert.ToString(payload.Value) ?? string.Empty;
            cachedPayloadValue.LastChangedTs = DateTime.Now;
        }
    }
    
    public PayloadLastValueCache? GetLastPayloadValueCacheByHardwareId(string hardwareId)
    {
        return _lastPayloadValueCache.FirstOrDefault(c => c.HardwareId == hardwareId);
    }
    
    private void InitLastPayloadValueCache()
    {
        using var dbContext = dbContextFactory.CreateDbContext();
        _lastPayloadValueCache = dbContext
            .ComponentsLast
            .AsNoTracking()
            .Select(c => new PayloadLastValueCache()
            {
                HardwareId = c.HardwareId,
                LastPayload = c.LastPayload ?? string.Empty,
                LastChangedTs = c.LastReceivedTs ?? DateTime.MinValue,
            })
            .ToList();
    }
    
    private void InitCounterCache()
    {
        using var dbContext = dbContextFactory.CreateDbContext();
        _knownCounters = dbContext
            .Counters
            .AsNoTracking()
            .ToList();
    }

    private void InitComponentCache()
    {
        using var dbContext = dbContextFactory.CreateDbContext();
        _knownComponents = dbContext
            .Components
            .AsNoTracking()
            .Include((c => c.Station))
            .Where(c => c.Removed == false && c.Station.Removed == false)
            .ToList();
    }
}