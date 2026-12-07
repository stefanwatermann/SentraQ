#tag WebPage
Begin LobBase.LobWebPage PageMapView
   AllowTabOrderWrap=   True
   Compatibility   =   ""
   ControlCount    =   0
   ControlID       =   ""
   CSSClasses      =   ""
   Enabled         =   False
   Height          =   400
   ImplicitInstance=   True
   Index           =   -2147483648
   Indicator       =   0
   IsImplicitInstance=   False
   LayoutDirection =   0
   LayoutType      =   0
   Left            =   0
   LockBottom      =   False
   LockHorizontal  =   False
   LockLeft        =   True
   LockRight       =   False
   LockTop         =   True
   LockVertical    =   False
   MinimumHeight   =   400
   MinimumWidth    =   600
   PanelIndex      =   0
   RequiresAuthenticatedUser=   True
   ScaleFactor     =   0.0
   TabIndex        =   0
   Title           =   "Karte"
   Top             =   0
   Visible         =   True
   Width           =   600
   _ImplicitInstance=   False
   _mDesignHeight  =   0
   _mDesignWidth   =   0
   _mPanelIndex    =   -1
   Begin HeaderContainer HeaderContainer1
      ControlCount    =   0
      ControlID       =   ""
      CSSClasses      =   ""
      Enabled         =   True
      Height          =   80
      Index           =   -2147483648
      Indicator       =   0
      LayoutDirection =   0
      LayoutType      =   0
      Left            =   0
      LockBottom      =   False
      LockedInPosition=   True
      LockHorizontal  =   False
      LockLeft        =   True
      LockRight       =   True
      LockTop         =   True
      LockVertical    =   False
      PanelIndex      =   0
      Scope           =   2
      ScrollDirection =   0
      TabIndex        =   0
      TabStop         =   True
      Tooltip         =   ""
      Top             =   0
      Visible         =   True
      Width           =   600
      _mDesignHeight  =   0
      _mDesignWidth   =   0
      _mPanelIndex    =   -1
   End
   Begin WebMapViewer MapViewer1
      AllowFullScreen =   False
      APIKey          =   ""
      ControlID       =   ""
      CSSClasses      =   ""
      Enabled         =   True
      HasScaleIndicator=   True
      Height          =   320
      Index           =   -2147483648
      Indicator       =   0
      Latitude        =   52.0799999999999982946974
      Left            =   0
      LockBottom      =   True
      LockedInPosition=   True
      LockHorizontal  =   False
      LockLeft        =   True
      LockRight       =   True
      LockTop         =   True
      LockVertical    =   False
      Longitude       =   9.2599999999999997868372
      MapType         =   0
      Mode            =   3
      ModeData        =   ""
      PanelIndex      =   0
      Renderer        =   0
      RouteDrawingColor=   &c007296
      RoutePenSize    =   4
      Scope           =   2
      StyleURL        =   ""
      TabIndex        =   2
      TabStop         =   True
      Tooltip         =   ""
      Top             =   80
      Visible         =   True
      Width           =   600
      Zoom            =   12
      _mPanelIndex    =   -1
   End
   Begin FooterContainer FooterContainer1
      ControlCount    =   0
      ControlID       =   ""
      CSSClasses      =   ""
      Enabled         =   True
      Height          =   30
      Index           =   -2147483648
      Indicator       =   0
      LayoutDirection =   0
      LayoutType      =   0
      Left            =   100
      LockBottom      =   True
      LockedInPosition=   True
      LockHorizontal  =   True
      LockLeft        =   False
      LockRight       =   False
      LockTop         =   False
      LockVertical    =   False
      PanelIndex      =   0
      Scope           =   2
      ScrollDirection =   0
      TabIndex        =   1
      TabStop         =   True
      Tooltip         =   ""
      Top             =   370
      Visible         =   True
      Width           =   400
      _mDesignHeight  =   0
      _mDesignWidth   =   0
      _mPanelIndex    =   -1
   End
   Begin WebTimer RefreshIconsTimer
      ControlID       =   ""
      Enabled         =   True
      Index           =   -2147483648
      Location        =   0
      LockedInPosition=   False
      PanelIndex      =   0
      Period          =   5000
      RunMode         =   2
      Scope           =   2
      _mPanelIndex    =   -1
   End
   Begin WebButton btnToggleMapView
      AllowAutoDisable=   False
      Cancel          =   False
      Caption         =   "Satellit"
      ControlID       =   ""
      CSSClasses      =   "verysmall"
      Default         =   False
      Enabled         =   True
      Height          =   23
      Index           =   -2147483648
      Indicator       =   0
      Left            =   10
      LockBottom      =   True
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   True
      LockRight       =   False
      LockTop         =   False
      LockVertical    =   False
      Outlined        =   False
      PanelIndex      =   0
      Scope           =   2
      TabIndex        =   3
      TabStop         =   True
      Tooltip         =   ""
      Top             =   367
      Visible         =   False
      Width           =   60
      _mPanelIndex    =   -1
   End
End
#tag EndWebPage

#tag WindowCode
	#tag Event
		Sub Opening()
		  RefreshIconsTimer.Period = App.ConfigValue("FrontendRefresh.PeriodSec", 5).IntegerValue * 1000
		End Sub
	#tag EndEvent


	#tag Method, Flags = &h21
		Private Sub SetCaptionToggleMapButton()
		  If MapViewer1.MapType = WebMapViewer.MapTypes.RoadMap Then
		    btnToggleMapView.Caption = "Satellit"
		  Else
		    btnToggleMapView.Caption = "Karte"
		  End
		End Sub
	#tag EndMethod


	#tag Property, Flags = &h21
		Private SaveClientPrefsRequired As Boolean = False
	#tag EndProperty


#tag EndWindowCode

#tag Events MapViewer1
	#tag Event
		Sub Shown()
		  If Session.UserClientPrefs.LastMapLatitude > 0 And _
		    Session.UserClientPrefs.LastMapLongitude > 0 And _
		    Session.UserClientPrefs.LastMapZoom > 0 And _
		    Session.UserClientPrefs.LastMapZoom <= 20 Then
		    MapViewer1.Latitude = Session.UserClientPrefs.LastMapLatitude
		    MapViewer1.Longitude = Session.UserClientPrefs.LastMapLongitude
		    MapViewer1.Zoom = Session.UserClientPrefs.LastMapZoom
		  Else
		    MapViewer1.Latitude = App.ConfigValue("Map.Default.Latitude").DoubleValue
		    MapViewer1.Longitude = App.ConfigValue("Map.Default.Longitude").DoubleValue
		    MapViewer1.Zoom = App.ConfigValue("Map.Default.Zoom", 12).IntegerValue
		  End
		  
		  MapViewer1.UpdateBrowser
		End Sub
	#tag EndEvent
	#tag Event
		Sub LocationSelected(location As WebMapLocation)
		  GoToURL("#station," + MapStation(location.Tag).Station.Uid)
		  
		End Sub
	#tag EndEvent
	#tag Event
		Sub Opening()
		  Me.RemoveAllLocations
		  
		  Var locationsWithFaults() As WebMapLocation
		  
		  For Each station As StationModel In App.DataSvc.Stations
		    Var location As New WebMapLocation(station.Latitude, station.Longitude)
		    Var ms As New MapStation(station, location)
		    location.Icon = station.CreateIcon()
		    location.Title = ms.DisplayTitle
		    location.Tag = ms
		    if not station.HasFaults then
		      Me.AddLocation(location)
		    Else
		      locationsWithFaults.Add(location)
		    end
		  Next
		  
		  // ensures that locations with faults are shown over all others locations on the map
		  // sorting impacts the list of stations, therefore this approach is used
		  For Each location As WebMapLocation In locationsWithFaults
		    Me.AddLocation(location)
		  next
		End Sub
	#tag EndEvent
	#tag Event
		Sub CenterChanged(latitude As Double, longitude As Double)
		  Session.UserClientPrefs.LastMapLatitude = latitude
		  Session.UserClientPrefs.LastMapLongitude = longitude
		  SaveClientPrefsRequired = true
		End Sub
	#tag EndEvent
	#tag Event
		Sub ZoomChanged(zoomLevel As Integer)
		  Session.UserClientPrefs.LastMapZoom = zoomLevel
		  SaveClientPrefsRequired = True
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events RefreshIconsTimer
	#tag Event
		Sub Run()
		  Log.Debug("PageMapView refresh-timer executed.", Session.SecureSessionId)
		  
		  For Each station As StationModel In App.DataSvc.Stations
		    Var location As WebMapLocation = MapViewer1.GetLocationByStationsUid(station.Uid)
		    If location <> Nil Then
		      Var ms As MapStation = MapStation(location.Tag)
		      If ms.LastFaultValue <> ms.Station.HasFaults Then
		        ms.LastFaultValue = ms.Station.HasFaults
		        MapViewer1.RemoveLocation(ms.MapLocation)
		        ms.MapLocation = location
		        location.Icon = station.CreateIcon()
		        location.Title = ms.DisplayTitle
		        location.Tag = ms
		        MapViewer1.AddLocation(ms.MapLocation)
		      End
		    End
		  Next
		  
		  MapViewer1.UpdateBrowser
		  
		  If SaveClientPrefsRequired Then
		    SaveClientPrefsRequired = false
		    Session.SaveUserClientPrefs
		  End
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events btnToggleMapView
	#tag Event
		Sub Pressed()
		  If MapViewer1.MapType = WebMapViewer.MapTypes.RoadMap Then
		    MapViewer1.MapType = WebMapViewer.MapTypes.Satellite
		  Else
		    MapViewer1.MapType = WebMapViewer.MapTypes.RoadMap
		  End
		  MapViewer1.UpdateBrowser
		  SetCaptionToggleMapButton
		End Sub
	#tag EndEvent
	#tag Event
		Sub Opening()
		  SetCaptionToggleMapButton
		End Sub
	#tag EndEvent
#tag EndEvents
#tag ViewBehavior
	#tag ViewProperty
		Name="RequiresAuthenticatedUser"
		Visible=true
		Group="Behavior"
		InitialValue="False"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="PanelIndex"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="ControlCount"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="_mPanelIndex"
		Visible=false
		Group="Behavior"
		InitialValue="-1"
		Type="Integer"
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
		Name="Name"
		Visible=true
		Group="ID"
		InitialValue=""
		Type="String"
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
	#tag ViewProperty
		Name="ControlID"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="String"
		EditorType="MultiLineEditor"
	#tag EndViewProperty
	#tag ViewProperty
		Name="Enabled"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="Height"
		Visible=true
		Group="Behavior"
		InitialValue="400"
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LayoutType"
		Visible=true
		Group="Behavior"
		InitialValue="LayoutTypes.Fixed"
		Type="LayoutTypes"
		EditorType="Enum"
		#tag EnumValues
			"0 - Fixed"
			"1 - Flex"
		#tag EndEnumValues
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockBottom"
		Visible=true
		Group="Behavior"
		InitialValue="False"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockHorizontal"
		Visible=true
		Group="Behavior"
		InitialValue="False"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockLeft"
		Visible=true
		Group="Behavior"
		InitialValue="True"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockRight"
		Visible=true
		Group="Behavior"
		InitialValue="False"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockTop"
		Visible=true
		Group="Behavior"
		InitialValue="True"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="LockVertical"
		Visible=true
		Group="Behavior"
		InitialValue="False"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="MinimumHeight"
		Visible=true
		Group="Behavior"
		InitialValue="400"
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="MinimumWidth"
		Visible=true
		Group="Behavior"
		InitialValue="600"
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="Title"
		Visible=true
		Group="Behavior"
		InitialValue="Untitled"
		Type="String"
		EditorType="MultiLineEditor"
	#tag EndViewProperty
	#tag ViewProperty
		Name="Visible"
		Visible=false
		Group="Behavior"
		InitialValue="True"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="Width"
		Visible=true
		Group="Behavior"
		InitialValue="600"
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="_ImplicitInstance"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="_mDesignHeight"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="_mDesignWidth"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="_mName"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="String"
		EditorType="MultiLineEditor"
	#tag EndViewProperty
	#tag ViewProperty
		Name="IsImplicitInstance"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="AllowTabOrderWrap"
		Visible=false
		Group="Behavior"
		InitialValue="True"
		Type="Boolean"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="TabIndex"
		Visible=true
		Group="Visual Controls"
		InitialValue=""
		Type="Integer"
		EditorType=""
	#tag EndViewProperty
	#tag ViewProperty
		Name="Indicator"
		Visible=false
		Group="Visual Controls"
		InitialValue=""
		Type="WebUIControl.Indicators"
		EditorType="Enum"
		#tag EnumValues
			"0 - Default"
			"1 - Primary"
			"2 - Secondary"
			"3 - Success"
			"4 - Danger"
			"5 - Warning"
			"6 - Info"
			"7 - Light"
			"8 - Dark"
			"9 - Link"
		#tag EndEnumValues
	#tag EndViewProperty
	#tag ViewProperty
		Name="LayoutDirection"
		Visible=true
		Group="WebView"
		InitialValue="LayoutDirections.LeftToRight"
		Type="LayoutDirections"
		EditorType="Enum"
		#tag EnumValues
			"0 - LeftToRight"
			"1 - RightToLeft"
			"2 - TopToBottom"
			"3 - BottomToTop"
		#tag EndEnumValues
	#tag EndViewProperty
	#tag ViewProperty
		Name="ScaleFactor"
		Visible=false
		Group="Behavior"
		InitialValue=""
		Type="Double"
		EditorType=""
	#tag EndViewProperty
#tag EndViewBehavior
