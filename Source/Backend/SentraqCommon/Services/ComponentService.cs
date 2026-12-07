// #######################################################################################
// Sentraq Plattform
// Copyright (c) 2026, Stefan Watermann, Watermann IT, Germany (www.watermann-it.de)
// Licensed under the GPL 3.0 license. See LICENSE file in the project root for details.
// #######################################################################################
using Microsoft.EntityFrameworkCore;
using SentraqCommon.Context;
using SentraqCommon.MqttMessageBuilder;
using SentraqCommon.MqttSender;
using SentraqModels.Data;

namespace SentraqCommon.Services;

/// <summary>
/// Manager access to components stored in table Component.
/// </summary>
/// <param name="logService"></param>
/// <param name="mqttMessageSender"></param>
/// <param name="mqttMessageBuilderFactory"></param>
/// <param name="userService"></param>
public class ComponentService(
    LogService logService,
    MqttMessageSender mqttMessageSender,
    MqttMessageBuilderFactory mqttMessageBuilderFactory,
    UserService userService,
    IDbContextFactory<DatabaseContext> dbContextFactory)
{
    public IEnumerable<ComponentLast> GetComponentsView(string stationUid)
    {
        using var dbContext = dbContextFactory.CreateDbContext();
        
        var components = dbContext
            .ComponentsLast
            .Include(c => c.Station)
            .Where(c => c.Station.Uid == stationUid)
            .OrderBy(c => c.DisplayOrder)
            .ToList();
        
        return components;
    }
    
    public void SendValue(string hardwareId, string? value, string changedBy)
    {
        var component = GetComponentByUid(hardwareId);

        if (component == null)
            throw new Exception($"Component with uid '{hardwareId}' not found");

        // create message for the target component
        var messageBuilder = mqttMessageBuilderFactory.CreateMessageBuilder(component.Station.StationControllerType);
        var payload = messageBuilder.CreatePayloadFor(component, value);

        // send data to component
        mqttMessageSender.SendAsync(payload, component.Station.Uid);

        logService.Add(
            LogService.Event.ComponentValueSet,
            LogService.Severity.Info,
            $"Component '{hardwareId}' has been set to {value} by user {changedBy}");
    }

    public void WriteComponent(Component component, string changedBy)
    {
        userService.ThrowWhenChangedByUserNotAdmin(changedBy);

        using var dbContext = dbContextFactory.CreateDbContext();

        var existing = dbContext
            .Components
            .SingleOrDefault(c => c.HardwareId == component.HardwareId);

        if (existing != null)
        {
            // update existing station
            existing.ShortName = component.ShortName;
            existing.DisplayName = component.DisplayName;
            existing.DisplayOrder = component.DisplayOrder;
            existing.AdjustmentFunction = component.AdjustmentFunction;
            existing.DisplayUnit = component.DisplayUnit;
            existing.MaxValue = component.MaxValue;
            existing.MinValue = component.MinValue;
            existing.Removed = false;
            existing.Type = component.Type;
            existing.Visible = component.Visible;
            existing.ForwardToHardwareId = component.ForwardToHardwareId;
            existing.StationId = component.StationId;
        }
        else
        {
            // add new station
            dbContext.Add(component);
        }

        dbContext.SaveChanges();
        
        logService.AddInfo(LogService.Event.ComponentChanged,
            $"Component {component.ShortName} ({component.HardwareId}) modified by {changedBy}.");
    }

    public void RemoveComponent(string hardwareId, string changedBy)
    {
        userService.ThrowWhenChangedByUserNotAdmin(changedBy);

        using var dbContext = dbContextFactory.CreateDbContext();

        var component = dbContext
                            .Components
                            .SingleOrDefault(c => c.HardwareId == hardwareId) ??
                        throw new KeyNotFoundException($"Component {hardwareId} not found.");

        component.Removed = true;

        dbContext.SaveChanges();
        
        logService.AddInfo(LogService.Event.ComponentRemoved,
            $"Component {component.ShortName} ({component.HardwareId}) removed by {changedBy}.");
    }

    private Component? GetComponentByUid(string uid)
    {
        using var dbContext = dbContextFactory.CreateDbContext();
        return dbContext
            .Components
            .Include(c => c.Station)
            .FirstOrDefault(c => c.HardwareId == uid);
    }
}