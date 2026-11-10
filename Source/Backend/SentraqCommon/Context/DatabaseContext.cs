// #######################################################################################
// Sentraq Plattform
// Copyright (c) 2026, Stefan Watermann, Watermann IT, Germany (www.watermann-it.de)
// Licensed under the GPL 3.0 license. See LICENSE file in the project root for details.
// #######################################################################################
using Microsoft.EntityFrameworkCore;
using SentraqModels.Data;
using SentraqModels.Enums;

namespace SentraqCommon.Context;

public class DatabaseContext : DbContext
{
    // ##### DbContext Profiling ##### 
    private static int _created;
    private static int _disposed;
    public static int Created => Volatile.Read(ref _created);
    public static int Disposed => Volatile.Read(ref _disposed);
    public static int NotDisposed => Created - Disposed;
    // ##### DbContext Profiling ##### 
    
    public DatabaseContext(DbContextOptions<DatabaseContext> options) : base(options)
    {
        // ##### DbContext Profiling ##### 
        Interlocked.Increment(ref _created);
        Console.WriteLine($"Created: {Created}, Disposed: {Disposed}, NotDisposed: {NotDisposed}");
        // ##### DbContext Profiling ##### 
        
        AppContext.SetSwitch("Npgsql.EnableLegacyTimestampBehavior", true);
        AppContext.SetSwitch("Npgsql.DisableDateTimeInfinityConversions", true);
    }

    // ##### DbContext Profiling ##### 
    public override void Dispose()
    {
        Interlocked.Increment(ref _disposed);
        Console.WriteLine($"Created: {Created}, Disposed: {Disposed}, NotDisposed: {NotDisposed}");
        base.Dispose();
    }
    public override async ValueTask DisposeAsync()
    {
        Interlocked.Increment(ref _disposed);
        Console.WriteLine($"Created: {Created}, Disposed: {Disposed}, NotDisposed: {NotDisposed}");
        await base.DisposeAsync();
    }
    // ##### DbContext Profiling ##### 
    
    public DbSet<EventData> EventData { get; init; }
    public DbSet<Station> Stations { get; init; }
    public DbSet<StationView> StationsView { get; init; }
    public DbSet<Component> Components { get; init; }
    public DbSet<ComponentView> ComponentsView { get; init; }
    public DbSet<Setting> Settings { get; init; }
    public DbSet<Alert> Alerts { get; init; }
    public DbSet<AlertView> AlertsView { get; init; }
    public DbSet<User> Users { get; init; }
    public DbSet<Log> Logs { get; init; }
    public DbSet<Counter> Counters { get; init; }
    public DbSet<Aggregation> Aggregations { get; init; }
    public DbSet<EventDataExport> EventDataExports { get; init; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Station>()
            .Property(e => e.StationControllerType)
            .HasConversion(
                c => c.ToString(),
                c => (StationControllerType)Enum.Parse(typeof(StationControllerType), c)
                );
        
        modelBuilder.Entity<Counter>()
            .Property(e => e.Type)
            .HasConversion(
                c => c.ToString(),
                c => (CounterType)Enum.Parse(typeof(CounterType), c)
            );
    }
}