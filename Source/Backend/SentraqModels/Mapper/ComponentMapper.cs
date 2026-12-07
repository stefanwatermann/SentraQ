// #######################################################################################
// Sentraq Plattform
// Copyright (c) 2026, Stefan Watermann, Watermann IT, Germany (www.watermann-it.de)
// Licensed under the GPL 3.0 license. See LICENSE file in the project root for details.
// #######################################################################################
using SentraqModels.Extensions;

namespace SentraqModels.Mapper;

public static class ComponentMapper
{
    public static Api.Component Map(Data.ComponentLast componentLast)
    {
        return new Api.Component()
        {
            StationUid = componentLast.Station.Uid ?? "unknown",
            HardwareId = componentLast.HardwareId,
            Type = componentLast.Type,
            DisplayName = componentLast.DisplayName,
            ShortName = componentLast.ShortName,
            CurrentValue = componentLast.AdjustedPayload(),
            LastReceivedTs = componentLast.LastReceivedTs,
            FirstReceivedTs = componentLast.FirstReceivedTs,
            MaxValue = componentLast.MaxValue,
            MinValue = componentLast.MinValue,
            DisplayUnit = componentLast.DisplayUnit,
            DisplayOrder = componentLast.DisplayOrder,
            AdjustmentFunction = componentLast.AdjustmentFunction
        };
    }
    
    public static Api.Component Map(Data.Component component)
    {
        return new Api.Component()
        {
            StationUid = component.Station?.Uid ?? "unknown",
            HardwareId = component.HardwareId,
            Type = component.Type,
            DisplayName = component.DisplayName,
            ShortName = component.ShortName,
            MaxValue = component.MaxValue,
            MinValue = component.MinValue,
            DisplayUnit = component.DisplayUnit,
            DisplayOrder = component.DisplayOrder,
            Removed = component.Removed,
            Visible = component.Visible,
            AdjustmentFunction = component.AdjustmentFunction,
            ForwardToHardwareId = component.ForwardToHardwareId
        };
    }
    
    public static Data.Component Map(Api.Component component, long stationId)
    {
        return new Data.Component()
        {
            StationId = stationId,
            HardwareId = component.HardwareId,
            Type = component.Type,
            DisplayName = component.DisplayName,
            ShortName = component.ShortName,
            MaxValue = component.MaxValue,
            MinValue = component.MinValue,
            DisplayUnit = component.DisplayUnit,
            DisplayOrder = component.DisplayOrder,
            Removed = component.Removed,
            Visible = component.Visible,
            AdjustmentFunction = component.AdjustmentFunction,
            ForwardToHardwareId = component.ForwardToHardwareId
        };
    }
}