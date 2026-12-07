#tag Class
Protected Class DataService
	#tag Method, Flags = &h0
		Sub ClearAlert(stationUid as string, user as string)
		  Var apiClient As New BackendApiControllerClient
		  Var data As New JSONItem
		  data.Value("user") = user
		  Var response As String = apiClient.Post("station/" + stationUid + "/clearAlert", data)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub Constructor()
		  Self.CacheUpdateLock = New Semaphore(1)
		  self.CacheUpdateLock.Type = self.AsyncDataReloadThreadType
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetAggregations(type as string, hardwareId as string, take as integer = 0) As AggregationModel()
		  Var url As String = "aggregation/" + type + "/" + hardwareId
		  
		  If take > 0 Then
		    url = url + "?take=" + Str(take)
		  end
		  
		  Var apiClient As New BackendApiControllerClient
		  Var response As String = apiClient.Get(url)
		  
		  Var result() As AggregationModel
		  
		  Var aggregations() As Variant = ParseJSON(response)
		  
		  For Each agg As Dictionary In aggregations
		    Var a As New AggregationModel
		    AggregationModel.FromDictionary(agg, a)
		    result.Add(a)
		  Next
		  
		  Return result
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetAlerts(uids() as string, dtFrom as DateTime, dtTo as Datetime) As AlertModel()
		  Var url As String = "alert?from=" + dtFrom.SQLDate + "&to=" + dtTo.SQLDate
		  
		  Var body As New JSONItem
		  body.Value("uid") = String.FromArray(uids, ",")
		  
		  Var apiClient As New BackendApiControllerClient
		  Var response As String = apiClient.Post(url, body)
		  
		  Var result() As AlertModel
		  
		  Var alerts() As Variant = ParseJSON(response)
		  
		  For Each alert As Dictionary In alerts
		    Var a As New AlertModel
		    AlertModel.FromDictionary(alert, a)
		    result.Add(a)
		  Next
		  
		  Return result
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetAlerts(uid as string, take as integer = 0) As AlertModel()
		  Var url As String = "alert/" + uid
		  
		  If take > 0 Then
		    url = url + "?take=" + Str(take)
		  end
		  
		  Var apiClient As New BackendApiControllerClient
		  Var response As String = apiClient.Get(url)
		  
		  Var result() As AlertModel
		  
		  Var alerts() As Variant = ParseJSON(response)
		  
		  For Each alert As Dictionary In alerts
		    Var a As New AlertModel
		    AlertModel.FromDictionary(alert, a)
		    result.Add(a)
		  Next
		  
		  Return result
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetBackendStatusInfo() As BackendStatusInfo
		  Var apiClient As New BackendApiControllerClient
		  Var response As String = apiClient.Get("status")
		  
		  Var statusInfo As New BackendStatusInfo
		  UserModel.FromJson(response, statusInfo)
		  
		  Return statusInfo
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetCachedComponentByHardwareId(hardwareId as string) As ComponentModel
		  For Each station As StationModel In Self.Stations
		    For Each component As ComponentModel In station.Components
		      If component.HardwareId = hardwareId Then
		        Return component
		      End
		    Next
		  Next
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetCachedStationByUid(uid as string) As StationModel
		  For Each station As StationModel In Self.Stations
		    If station.Uid = uid Then
		      Return station
		    End
		  Next
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetCachedUserByLogin(login as string) As UserModel
		  For Each user As UserModel In Self.Users
		    If user.Login = login Then
		      Return user
		    End
		  Next
		  return nil
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetComponents(station as StationModel) As ComponentModel()
		  // reads all components from Component table of the given station
		  
		  Var apiClient As New BackendApiControllerClient
		  Var response As String = apiClient.Get("components/station/" + station.Uid)
		  
		  Var components() As Variant = ParseJSON(response)
		  Var result() As ComponentModel
		  
		  For Each component As Dictionary In components
		    Var c As  New ComponentModel
		    ComponentModel.FromDictionary(component, c)
		    result.Add(c)
		  Next
		  
		  Return result
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetComponentsLast() As Variant()
		  Log.Debug(CurrentMethodName)
		  Var apiClient As New BackendApiControllerClient
		  Var r As String = apiClient.Get("/components/last")
		  return ParseJSON(r)
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetEventDataExport(uids() as string, types() as string, dtFrom as DateTime, dtTo as DateTime, executingLogin as string) As EventDataExportModel()
		  Var url As String = "eventData/export"
		  
		  Var body As new JSONItem
		  body.Value("uid") = String.FromArray(uids, ",")
		  body.Value("type") = String.FromArray(types, ",")
		  body.Value("from") = dtFrom.SQLDate
		  body.Value("to") = dtTo.SQLDate
		  
		  Var apiClient As New BackendApiControllerClient
		  Var response As String = apiClient.Post(url, body, executingLogin)
		  
		  Var result() As EventDataExportModel
		  
		  Var data() As Variant = ParseJSON(response)
		  
		  For Each e As Dictionary In data
		    Var a As New EventDataExportModel
		    EventDataExportModel.FromDictionary(e, a)
		    result.Add(a)
		  Next
		  
		  Return result
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function GetStations() As Variant()
		  Log.Debug(CurrentMethodName)
		  Var apiClient As New BackendApiControllerClient
		  Var r As String = apiClient.Get("station")
		  return ParseJSON(r)
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetUserByPasskeyRequestCode(resetCode as string) As UserModel
		  Var apiClient As New BackendApiControllerClient
		  Var response As String = apiClient.Get("user/byPasskeyRequestCode/" + resetCode)
		  Var user As New UserModel
		  UserModel.FromJson(response, user)
		  Return user
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetUserByPasswordResetCode(resetCode as string) As UserModel
		  Var apiClient As New BackendApiControllerClient
		  Var response As String = apiClient.Get("user/byResetCode/" + resetCode)
		  Var user As New UserModel
		  UserModel.FromJson(response, user)
		  Return user
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetUsers(doReloadFromBackend as boolean = false) As UserModel()
		  // User Objekte werden gecached und nur beim ersten Aufruf vom Backend geladen.
		  If Self.Users.Count = 0 or doReloadFromBackend Then
		    ReadAndCacheUsers()
		  End
		  
		  Self.users.Sort(AddressOf SortUsers)
		  
		  Return Self.Users
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function PopulateEventData(response as string) As EventDataModel()
		  Var evDicts() As Variant = ParseJSON(response)
		  Var events() As EventDataModel
		  For Each ev As Dictionary In evDicts
		    Var eventData As New EventDataModel
		    EventDataModel.FromDictionary(ev, eventData)
		    events.Add(eventData)
		  Next
		  
		  Return events
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub ReadAndCacheStationsAndComponents(withClear as Boolean = false, doAsync as boolean = false)
		  If doAsync then
		    // async
		    Thread.StartMethod(AddressOf Self.ReadStationsAndComponentsForAsync, withClear, Self.AsyncDataReloadThreadType, AddressOf Self.UpdateStationsCacheForAsync)
		  Else
		    MyProfiler.Start("DataReload")
		    Var stations() As Variant = GetStations()
		    Var components() As Variant = GetComponentsLast()
		    UpdateStationsCache(stations, components, withClear)
		    MyProfiler.Stop("DataReload")
		  end
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Sub ReadAndCacheUsers()
		  Var apiClient As New BackendApiControllerClient
		  Var response As String = apiClient.Get("user")
		  
		  Self.users.RemoveAll
		  
		  Var userDicts() As Variant = ParseJSON(response)
		  
		  For Each ud As Dictionary In userDicts
		    Var user As New UserModel
		    UserModel.FromDictionary(ud, user)
		    Self.Users.Add(user)
		  Next
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub ReadStation(stationUid as string)
		  Var apiClient As New BackendApiControllerClient
		  Var response As String = apiClient.Get("station/" + stationUid)
		  
		  If response.Length > 0 Then
		    Var s As StationModel = GetCachedStationByUid(stationUid)
		    StationModel.FromJson(response, s)
		  End
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function ReadStationsAndComponentsForAsync(value as Variant) As Variant
		  MyProfiler.Start("DataReloadAsync")
		  
		  Var d As New Dictionary
		  
		  Try
		    d.Value("withClear") = value.BooleanValue
		    d.Value("stations") = self.GetStations()
		    d.value("components") = self.GetComponentsLast()
		    Log.Debug("done.", CurrentMethodName)
		  Catch e As RuntimeException
		    Log.Error("Reading Stations and Components failed during an async process.", e, CurrentMethodName)
		  Finally
		    Return d
		  End
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function ReadTableData(tableName as string, whereCondition as string, desc as Boolean = false, limit as Integer = 50) As Variant()
		  Var apiClient As New BackendApiControllerClient
		  Var response As String = apiClient.Post("table/" + tableName + "?desc=" + Str(desc).Lowercase + "&limit=" + Str(limit), whereCondition)
		  return ParseJSON(response)
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub SetComponentValue(hardwareId as string, value as string, executingLogin as string)
		  Var apiClient As New BackendApiControllerClient
		  Var response As String = apiClient.Post("components/setValue/" + hardwareId, value, executingLogin)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub SetMaintenanceMode(station as stationModel, start as boolean, executingLogin as string)
		  Var apiClient As New BackendApiControllerClient
		  Var response As String = apiClient.Post("station/" + station.Uid + "/" + If(start, "startMaintenance", "endMaintenance"), Nil, executingLogin)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function SortUsers(a as UserModel, b as UserModel) As Integer
		  If a.Name > b.Name Then Return 1
		  If a.Name < b.Name Then Return -1
		  Return 0
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Sub UpdateComponentsCache(station as StationModel, components() as Variant)
		  Var updatedHardwareIds() As String
		  
		  // add and update cached components
		  For Each component As Dictionary In components
		    If component.Value("StationUid") = station.Uid Then
		      
		      Var doAdd As Boolean = False
		      
		      Var c As  ComponentModel = GetCachedComponentByHardwareId(component.Value("HardwareId"))
		      If c = Nil Then
		        c = New ComponentModel
		        doAdd = True
		      End
		      
		      ComponentModel.FromDictionary(component, c)
		      
		      If doAdd Then
		        station.Components.Add(c)
		      End
		      
		      updatedHardwareIds.Add(c.HardwareId)
		      
		    End
		  Next
		  
		  // remove components no longer present in backend response for this station
		  // (otherwise stale ComponentModel instances accumulate for the lifetime of the app)
		  For i As Integer = station.Components.Count - 1 DownTo 0
		    If updatedHardwareIds.IndexOf(station.Components(i).HardwareId) = -1 Then
		      station.Components.RemoveAt(i)
		    End
		  Next
		  
		  Log.Debug(Str(station.Components.Count) + " components in cache for station " + station.DisplayName)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Sub UpdateStationsCache(stations() as Variant, components() as Variant, withClear as Boolean)
		  Try
		    Self.CacheUpdateLock.Signal
		    
		    Log.Debug(Str(stations.Count) + " Stations and " + Str(components.Count) + " Components loaded from backend. Now updating cache with clear=" + Str(withClear), CurrentMethodName)
		    
		    If withClear Then
		      Self.Stations.RemoveAll
		    End
		    
		    Var addedOrUpdatedStationUid() As String
		    
		    // add and update stations
		    For Each station As Dictionary In stations
		      
		      Var s As StationModel = GetCachedStationByUid(station.Value("Uid"))
		      If s = Nil Then
		        s = New StationModel
		        StationModel.FromDictionary(station, s)
		        Self.Stations.Add(s)
		      Else
		        StationModel.FromDictionary(station, s)
		      End
		      
		      UpdateComponentsCache(s, components)
		      
		      addedOrUpdatedStationUid.Add(s.Uid)
		      
		    Next
		    
		    // remove station no longer visible (or removed in db)
		    For i as integer = Self.Stations.Count - 1 downto 0
		      If addedOrUpdatedStationUid.IndexOf(Self.Stations(i).Uid) = -1 Then
		        Self.Stations.RemoveAt(i)
		      end
		    next
		    
		    Log.Debug(Str(Self.Stations.Count) + " stations in cache.")
		    
		  Catch e As RuntimeException
		    Log.Error("Failed to update stations in cache.", e, CurrentMethodName)
		    
		  Finally
		    Self.CacheUpdateLock.Release
		    
		  end
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Sub UpdateStationsCacheForAsync(value as variant)
		  Log.Debug("ENTER", CurrentMethodName)
		  try
		    Var d As Dictionary = value
		    Var stations() As Variant = d.Value("stations")
		    Var components() As Variant = d.Value("components")
		    Var withClear As Boolean = d.Value("withClear").BooleanValue
		    self.UpdateStationsCache(stations, components, withClear)
		  Catch e As RuntimeException
		    Log.Error("Updating Stations and Components failed during an async process.", e, CurrentMethodName)
		  Finally
		    MyProfiler.Stop("DataReloadAsync")
		    Log.Debug("LEAVE", CurrentMethodName)
		  end
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub UserLoggedOn(login as string, methode as string)
		  Var apiClient As New BackendApiControllerClient
		  Var response As String = apiClient.Post("user/loggedOn/" + methode + "/" + login, Nil)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub UserRequestPasskey(login as string)
		  Var apiClient As New BackendApiControllerClient
		  Var response As String = apiClient.Post("user/requestPasskey/" + login, Nil)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub UserRequestPasswordReset(login as string)
		  Var apiClient As New BackendApiControllerClient
		  Var response As String = apiClient.Post("user/requestPasswordReset/" + login, Nil)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub UserSetNewPasskey(login as string, passkeyHash as string)
		  Var apiClient As New BackendApiControllerClient
		  Var data As New JSONItem
		  data.Value("newPasskeyHash") = passkeyHash
		  Var response As String = apiClient.Post("user/setNewPasskey/" + login, data)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub UserSetNewPassword(login as string, pwdHash as string)
		  Var apiClient As New BackendApiControllerClient
		  Var data As New JSONItem
		  data.Value("newPwdHash") = pwdHash
		  Var response As String = apiClient.Post("user/setNewPassword/" + login, data)
		End Sub
	#tag EndMethod


	#tag ComputedProperty, Flags = &h21
		#tag Getter
			Get
			  Var a As Boolean = App.ConfigValue("DataReload.Preemtive", False).BooleanValue
			  If a Then
			    Return Thread.Types.Preemptive
			  Else
			    Return Thread.Types.Cooperative
			  end
			End Get
		#tag EndGetter
		Private AsyncDataReloadThreadType As Thread.Types
	#tag EndComputedProperty

	#tag Property, Flags = &h21
		Private CacheUpdateLock As Semaphore
	#tag EndProperty

	#tag Property, Flags = &h0
		Stations() As StationModel
	#tag EndProperty

	#tag Property, Flags = &h21
		Private Users() As UserModel
	#tag EndProperty


	#tag ViewBehavior
		#tag ViewProperty
			Name="Name"
			Visible=true
			Group="ID"
			InitialValue=""
			Type="String"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Index"
			Visible=true
			Group="ID"
			InitialValue="-2147483648"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Super"
			Visible=true
			Group="ID"
			InitialValue=""
			Type="String"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Left"
			Visible=true
			Group="Position"
			InitialValue="0"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Top"
			Visible=true
			Group="Position"
			InitialValue="0"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
