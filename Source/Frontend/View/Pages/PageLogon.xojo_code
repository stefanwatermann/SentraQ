#tag WebPage
Begin LobBase.LobWebPage PageLogon
   AllowTabOrderWrap=   True
   Compatibility   =   ""
   ControlCount    =   0
   ControlID       =   ""
   CSSClasses      =   ""
   Enabled         =   False
   Height          =   550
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
   MinimumHeight   =   550
   MinimumWidth    =   320
   PanelIndex      =   0
   RequiresAuthenticatedUser=   False
   ScaleFactor     =   0.0
   TabIndex        =   0
   Title           =   "Login"
   Top             =   0
   Visible         =   True
   Width           =   600
   _ImplicitInstance=   False
   _mDesignHeight  =   0
   _mDesignWidth   =   0
   _mPanelIndex    =   -1
   Begin WebButton btnLogon
      AllowAutoDisable=   False
      Cancel          =   False
      Caption         =   "Anmelden"
      ControlID       =   ""
      CSSClasses      =   "small"
      Default         =   True
      Enabled         =   True
      Height          =   38
      Index           =   -2147483648
      Indicator       =   2
      Left            =   200
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   True
      LockLeft        =   False
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      Outlined        =   False
      PanelIndex      =   0
      Scope           =   2
      TabIndex        =   2
      TabStop         =   True
      Tooltip         =   ""
      Top             =   350
      Visible         =   True
      Width           =   200
      _mPanelIndex    =   -1
   End
   Begin WebTextField tbUserName
      AllowAutoComplete=   False
      AllowSpellChecking=   False
      Caption         =   ""
      ControlID       =   ""
      CSSClasses      =   "small"
      Enabled         =   True
      FieldType       =   0
      Format          =   ""
      Height          =   38
      Hint            =   "Benutzername"
      Index           =   -2147483648
      Indicator       =   0
      Left            =   160
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   True
      LockLeft        =   False
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      MaximumCharactersAllowed=   0
      PanelIndex      =   0
      ReadOnly        =   False
      Scope           =   2
      TabIndex        =   3
      TabStop         =   True
      Text            =   ""
      TextAlignment   =   2
      Tooltip         =   ""
      Top             =   245
      Visible         =   True
      Width           =   280
      _mPanelIndex    =   -1
   End
   Begin WebTextField tbPassword
      AllowAutoComplete=   False
      AllowSpellChecking=   False
      Caption         =   ""
      ControlID       =   ""
      CSSClasses      =   "small"
      Enabled         =   True
      FieldType       =   1
      Format          =   ""
      Height          =   38
      Hint            =   "Passwort"
      Index           =   -2147483648
      Indicator       =   0
      Left            =   160
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   True
      LockLeft        =   False
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      MaximumCharactersAllowed=   0
      PanelIndex      =   0
      ReadOnly        =   False
      Scope           =   2
      TabIndex        =   4
      TabStop         =   True
      Text            =   ""
      TextAlignment   =   2
      Tooltip         =   ""
      Top             =   295
      Visible         =   True
      Width           =   280
      _mPanelIndex    =   -1
   End
   Begin WebLabel lbCaption
      Bold            =   False
      ControlID       =   ""
      CSSClasses      =   ""
      Enabled         =   True
      FontName        =   ""
      FontSize        =   22.0
      Height          =   38
      HTMLElement     =   0
      Index           =   -2147483648
      Indicator       =   0
      Italic          =   False
      Left            =   160
      LockBottom      =   False
      LockedInPosition=   True
      LockHorizontal  =   True
      LockLeft        =   False
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      Multiline       =   False
      PanelIndex      =   0
      Scope           =   2
      TabIndex        =   6
      TabStop         =   True
      Text            =   "Anmelden"
      TextAlignment   =   2
      TextColor       =   &c000000
      Tooltip         =   ""
      Top             =   60
      Underline       =   False
      Visible         =   True
      Width           =   280
      _mPanelIndex    =   -1
   End
   Begin WebButton btnNewPwd
      AllowAutoDisable=   False
      Cancel          =   False
      Caption         =   "Passwort vergessen"
      ControlID       =   ""
      CSSClasses      =   "xsmall"
      Default         =   False
      Enabled         =   True
      Height          =   38
      Index           =   -2147483648
      Indicator       =   9
      Left            =   200
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   True
      LockLeft        =   False
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      Outlined        =   False
      PanelIndex      =   0
      Scope           =   2
      TabIndex        =   7
      TabStop         =   True
      Tooltip         =   ""
      Top             =   390
      Visible         =   True
      Width           =   200
      _mPanelIndex    =   -1
   End
   Begin DialogYesNo DialogRequestNewPwd
      ControlCount    =   0
      ControlID       =   ""
      CSSClasses      =   ""
      Enabled         =   True
      Height          =   230
      Index           =   -2147483648
      Indicator       =   0
      LayoutDirection =   0
      LayoutType      =   0
      Left            =   20
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   False
      LockRight       =   False
      LockTop         =   False
      LockVertical    =   False
      PanelIndex      =   0
      Position        =   0
      Scope           =   2
      TabIndex        =   9
      TabStop         =   True
      Tooltip         =   ""
      Top             =   45
      Visible         =   True
      Width           =   400
      _mDesignHeight  =   0
      _mDesignWidth   =   0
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
      Left            =   20
      LockBottom      =   True
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   True
      LockRight       =   True
      LockTop         =   False
      LockVertical    =   False
      PanelIndex      =   0
      Scope           =   2
      ScrollDirection =   0
      TabIndex        =   10
      TabStop         =   True
      Tooltip         =   ""
      Top             =   520
      Visible         =   True
      Width           =   560
      _mDesignHeight  =   0
      _mDesignWidth   =   0
      _mPanelIndex    =   -1
   End
   Begin WebUserAuthentication PasskeyAuthentication
      ApplicationName =   "Example Application"
      ControlID       =   ""
      Domain          =   "example.com"
      Enabled         =   True
      Index           =   -2147483648
      LockedInPosition=   False
      PanelIndex      =   0
      Scope           =   2
      Timeout         =   60000
      _mPanelIndex    =   -1
   End
   Begin WebButton btnPasskeyLogon
      AllowAutoDisable=   False
      Cancel          =   False
      Caption         =   "Mit Passkey anmelden"
      ControlID       =   ""
      CSSClasses      =   ""
      Default         =   True
      Enabled         =   True
      Height          =   50
      Index           =   -2147483648
      Indicator       =   1
      Left            =   161
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   True
      LockLeft        =   False
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      Outlined        =   False
      PanelIndex      =   0
      Scope           =   2
      TabIndex        =   11
      TabStop         =   True
      Tooltip         =   ""
      Top             =   120
      Visible         =   True
      Width           =   279
      _mPanelIndex    =   -1
   End
   Begin WebLabel Label1
      Bold            =   False
      ControlID       =   ""
      CSSClasses      =   "small"
      Enabled         =   True
      FontName        =   ""
      FontSize        =   0.0
      Height          =   38
      HTMLElement     =   0
      Index           =   -2147483648
      Indicator       =   0
      Italic          =   False
      Left            =   250
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   True
      LockLeft        =   False
      LockRight       =   False
      LockTop         =   True
      LockVertical    =   False
      Multiline       =   False
      PanelIndex      =   0
      Scope           =   2
      TabIndex        =   12
      TabStop         =   True
      Text            =   "oder"
      TextAlignment   =   2
      TextColor       =   &c000000FF
      Tooltip         =   ""
      Top             =   200
      Underline       =   False
      Visible         =   True
      Width           =   100
      _mPanelIndex    =   -1
   End
   Begin DialogPasskeyMessage DialogPasskeyMessage1
      ControlCount    =   0
      ControlID       =   ""
      CSSClasses      =   ""
      Enabled         =   True
      Height          =   400
      Index           =   -2147483648
      Indicator       =   0
      LayoutDirection =   0
      LayoutType      =   0
      Left            =   0
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   False
      LockRight       =   False
      LockTop         =   False
      LockVertical    =   False
      PanelIndex      =   0
      Position        =   0
      Scope           =   2
      TabIndex        =   13
      TabStop         =   True
      Tooltip         =   ""
      Top             =   0
      Visible         =   True
      Width           =   600
      _mDesignHeight  =   0
      _mDesignWidth   =   0
      _mPanelIndex    =   -1
   End
   Begin DialogCreatePasskey DialogCreatePasskey1
      ControlCount    =   0
      ControlID       =   ""
      CSSClasses      =   ""
      Enabled         =   True
      Height          =   400
      Index           =   -2147483648
      Indicator       =   0
      LayoutDirection =   0
      LayoutType      =   0
      Left            =   0
      LockBottom      =   False
      LockedInPosition=   False
      LockHorizontal  =   False
      LockLeft        =   False
      LockRight       =   False
      LockTop         =   False
      LockVertical    =   False
      PanelIndex      =   0
      Position        =   0
      Scope           =   2
      TabIndex        =   14
      TabStop         =   True
      Tooltip         =   ""
      Top             =   0
      Visible         =   True
      Width           =   600
      _mDesignHeight  =   0
      _mDesignWidth   =   0
      _mPanelIndex    =   -1
   End
End
#tag EndWebPage

#tag WindowCode
	#tag Event
		Sub Shown()
		  ShowHint("")
		End Sub
	#tag EndEvent


	#tag Method, Flags = &h21
		Private Function HandleTooManyLogons() As Boolean
		  If FailedLogonCount > 5 Then
		    Log.Warning("Too many failed login attempts. Remote-IP: " + Session.RemoteAddress + "; HTTP-Header: " + Session.RawHeaders, Session.SecureSessionId)
		    Session.CurrentPage = PageNoAccess
		    return true
		  End
		  return false
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Sub ShowHint(msg as string)
		  If msg.Trim <> "" Then
		    MessageBox(App.GetAlertMessage(msg))
		  End
		  
		End Sub
	#tag EndMethod


	#tag Note, Name = Readme
		WICHTIG: Die Konstante Session.kAuthenticationSalt muss individuell für die App geändert sein!
		
	#tag EndNote


	#tag Property, Flags = &h21
		Private FailedLogonCount As Integer = 0
	#tag EndProperty


#tag EndWindowCode

#tag Events btnLogon
	#tag Event
		Sub Pressed()
		  Try
		    if HandleTooManyLogons then return
		    
		    Var username As String = tbUserName.Text.Sanitize(60)
		    var password as string = tbPassword.Text.Sanitize(60)
		    
		    If username = "" Or password = "" Then
		      Session.Authenticator.ClearCurrentUser
		      ShowHint("Bitte Benutzernamen und Passwort angeben.")
		      FailedLogonCount = FailedLogonCount + 1
		      
		    Else
		      Session.Authenticator.SetCurrentUser(username, password)
		      
		      If Session.Authenticator.IsAuthenticatedUser Then
		        Session.WasPasskeyAuthentication = False
		        Log.Info("User logged on: " + Session.Authenticator.CurrentUserName, Session.SecureSessionId)
		        App.DataSvc.UserLoggedOn(Session.Authenticator.CurrentUserName, "up")
		        If Session.CurrentAction <> "" Then
		          GoToURL("#" + Session.CurrentAction)
		        Else
		          GoToURL("#station")
		        End
		      Else
		        Session.Authenticator.ClearCurrentUser
		        ShowHint("Die Anmeldung hat leider nicht geklappt. Bitte prüfen Sie Ihren Benutzernamen und Ihr Passwort.")
		        FailedLogonCount = FailedLogonCount + 1
		        Log.Warning("User logon failed: invalid user/password (FailedLogonCount=" + Str(FailedLogonCount) + ", User=" + username + ").", Session.SecureSessionId)
		      End
		      
		    End
		    
		  Catch e As RuntimeException
		    Session.Authenticator.ClearCurrentUser
		    ShowHint("Es ist ein Fehler aufgetreten. Die Anmeldung hat leider nicht geklappt. Bitte versuchen Sie es später noch einmal.")
		    FailedLogonCount = FailedLogonCount + 1
		    Log.Error("User logon failed.", e, Session.SecureSessionId)
		    
		  End
		  
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events btnNewPwd
	#tag Event
		Sub Pressed()
		  If HandleTooManyLogons Then Return
		  
		  Var username As String = tbUserName.Text.Sanitize(60)
		  If username.Length > 1 Then
		    DialogRequestNewPwd.Show("Möchten Sie Ihr Passwort zurücksetzen? Sie erhalten eine E-Mail mit einem Link und können anschließend ein neues Passwort setzen.")
		  Else
		    MessageBox("Bitte geben Sie Ihren Benutzernamen an, um ein neues Passwort anzufordern.")
		  End
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events DialogRequestNewPwd
	#tag Event
		Sub YesClicked(tag as Variant)
		  Try
		    Var username As String = tbUserName.Text.Sanitize(60)
		    App.DataSvc.UserRequestPasswordReset(username)
		  Catch e As RuntimeException
		    Log.Error("Failed to request new password.", e, CurrentMethodName)
		  end
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events PasskeyAuthentication
	#tag Event
		Sub AuthenticationSucceeded(userId As String, credentialId As String, authenticationAttempts As Integer)
		  var currentUser as UserModel = App.DataSvc.GetCachedUserByLogin(userId)
		  Session.Authenticator.SetCurrentUser(currentUser.Hash, true)
		  
		  If Session.Authenticator.IsAuthenticatedUser Then
		    
		    Session.WasPasskeyAuthentication = True
		    Log.Info("User logged on: " + Session.Authenticator.CurrentUserName, Session.SecureSessionId)
		    App.DataSvc.UserLoggedOn(Session.Authenticator.CurrentUserName, "pk")
		    
		    If Session.CurrentAction <> "" Then
		      GoToURL("#" + Session.CurrentAction)
		    Else
		      GoToURL("#station")
		    End
		    
		  Else
		    ShowHint("Die Anmeldung hat leider nicht geklappt. Bitte prüfen Sie Ihren Passkey oder legen Sie einen neuen Passkey an.")
		    FailedLogonCount = FailedLogonCount + 1
		    Log.Warning("User logon failed: invalid passkey (FailedLogonCount=" + Str(FailedLogonCount) + ", User=" + tbUserName.Text.Sanitize(60) + ").", Session.SecureSessionId)
		  End
		End Sub
	#tag EndEvent
	#tag Event
		Function CredentialRequested(userId As String, credentialId As String) As WebAuthenticationCredential
		  for each user as UserModel in App.DataSvc.GetUsers
		    If user.Login = userId Then
		      Return user.PasskeyIdentDecoded.ToWebAuthenticationCredential
		    end
		  Next
		  
		  raise new RuntimeException("Passkey-Anmeldung nicht möglich.")
		End Function
	#tag EndEvent
	#tag Event
		Sub Error(message As String)
		  DialogPasskeyMessage1.Show(message)
		End Sub
	#tag EndEvent
	#tag Event
		Sub Opening()
		  Me.ApplicationName = App.AppHeaderTitle
		  Me.Domain = Session.PasskeyDomain
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events btnPasskeyLogon
	#tag Event
		Sub Pressed()
		  If HandleTooManyLogons Then Return
		  
		  PasskeyAuthentication.Authenticate
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events DialogPasskeyMessage1
	#tag Event
		Sub CreatePasskeyPressed()
		  DialogCreatePasskey1.Show
		End Sub
	#tag EndEvent
#tag EndEvents
#tag Events DialogCreatePasskey1
	#tag Event
		Sub OkPressed(username as string, password as string)
		  Try
		    ShowHint("")
		    
		    if HandleTooManyLogons then return
		    
		    If username = "" Or password = "" Then
		      ShowHint("Bitte Benutzernamen und Passwort angeben.")
		      FailedLogonCount = FailedLogonCount + 1
		      
		    Else
		      Session.Authenticator.SetCurrentUser(username, password)
		      
		      If Session.Authenticator.IsAuthenticatedUser Then
		        Log.Info("User logged on: " + Session.Authenticator.CurrentUserName, Session.SecureSessionId)
		        App.DataSvc.UserLoggedOn(Session.Authenticator.CurrentUserName, "up")
		        
		        // Passkey Code emailen
		        App.DataSvc.UserRequestPasskey(username)
		        
		        MessageBox( _
		        "<raw><div class='mx-4'>" +_
		        "<div class='mb-2'>Es wurde eine E-Mail an die hinterlegte E-Mail Adresse versendet. Prüfen Sie nun Ihren Posteingang.</div>" +_
		        "<div class='small'>Es kann einige Minuten dauern, bis die E-Mail bei Ihnen eintrifft. Prüfen Sie auch Ihren SPAM Ordner.</div>" +_
		        "</div></raw>")
		        
		        Me.Close
		        
		      Else
		        ShowHint("Die Anmeldung hat leider nicht geklappt. Bitte prüfen Sie Ihren Benutzernamen und Ihr Passwort.")
		        FailedLogonCount = FailedLogonCount + 1
		        Log.Warning("User logon failed: invalid user/password (FailedLogonCount=" + Str(FailedLogonCount) + ", User=" + username + ").", Session.SecureSessionId)
		      End
		      
		    End
		    
		  Catch e As RuntimeException
		    ShowHint("Es ist ein Fehler aufgetreten. Die Anmeldung hat leider nicht geklappt. Bitte versuchen Sie es später noch einmal.")
		    FailedLogonCount = FailedLogonCount + 1
		    Log.Error("User logon failed.", e, Session.SecureSessionId)
		    
		  Finally
		    Session.Authenticator.ClearCurrentUser
		    
		  End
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
