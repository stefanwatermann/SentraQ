#tag Class
Protected Class BackendApiControllerClient
	#tag Method, Flags = &h0
		Sub Constructor()
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function Delete(path as string, executingLogin as string = "") As String
		  Log.Debug("Call to DELETE " + path, CurrentMethodName)
		  
		  Var response As String
		  
		  path = If(path.BeginsWith("/"), path, "/" + path)
		  
		  Var url As String = Self.ControllerApiUrl + "/api" + path
		  
		  Var client As URLConnection = GetHttpClient
		  
		  If executingLogin <> "" Then
		    client.RequestHeader("X-LOGIN") = executingLogin
		  End
		  
		  response = client.SendSync("DELETE", url)
		  
		  If client.HTTPStatusCode <> 200 Then
		    Raise New RuntimeException("DELETE request to '" + url + "'failed: [" + Str(client.HttpStatusCode) + "] " + response)
		  End
		  
		  Return response
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function Get(path as string) As string
		  Log.Debug("Call to GET " + path, CurrentMethodName)
		  
		  // backend-api must be online and configured correctly
		  Var response As String
		  
		  path = If(path.BeginsWith("/"), path, "/" + path)
		  
		  Var url As String = Self.ControllerApiUrl + "/api" + path
		  
		  var client as URLConnection = GetHttpClient
		  response = client.SendSync("GET", url, 30)
		  
		  If client.HTTPStatusCode <> 200 Then
		    Raise New RuntimeException("GET request to '" + url + "'failed: [" + Str(client.HttpStatusCode) + "] " + response)
		  End
		  
		  Return response
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function GetHttpClient() As URLConnection
		  Var client As New URLConnection
		  client.RequestHeader(kControllerApiAuthKeyHeaderName) = Self.ControllerApiAuthKeyValue
		  return client
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function Post(path as string, data as JSONItem, executingLogin as string = "") As String
		  Log.Debug("Call to POST " + path, CurrentMethodName)
		  
		  Var response As String
		  
		  path = If(path.BeginsWith("/"), path, "/" + path)
		  
		  Var url As String = Self.ControllerApiUrl + "/api" + path
		  
		  Var client As URLConnection = GetHttpClient
		  
		  If data <> Nil Then
		    client.SetRequestContent(data.ToString, "application/json")
		  End
		  
		  If executingLogin <> "" Then
		    client.RequestHeader("X-LOGIN") = executingLogin
		  End
		  
		  response = client.SendSync("POST", url)
		  
		  If client.HTTPStatusCode <> 200 Then
		    Raise New RuntimeException("POST request to '" + url + "'failed: [" + Str(client.HttpStatusCode) + "] " + response)
		  End
		  
		  Return response
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function Post(path as string, data as string, executingLogin as string = "") As String
		  Log.Debug("Call to POST " + path, CurrentMethodName)
		  
		  Var response As String
		  
		  path = If(path.BeginsWith("/"), path, "/" + path)
		  
		  Var url As String = Self.ControllerApiUrl + "/api" + path
		  
		  Var client As URLConnection = GetHttpClient
		  
		  If data <> "" Then
		    client.SetRequestContent("""" + data.ReplaceAll("""", "\""") + """", "application/json")
		  End
		  
		  If executingLogin <> "" Then
		    client.RequestHeader("X-LOGIN") = executingLogin
		  End
		  
		  response = client.SendSync("POST", url)
		  
		  If client.HTTPStatusCode <> 200 And client.HTTPStatusCode <> 204 Then
		    Raise New RuntimeException("POST request to '" + url + "'failed: [" + Str(client.HttpStatusCode) + "] " + response)
		  End
		  
		  Return response
		End Function
	#tag EndMethod


	#tag ComputedProperty, Flags = &h21
		#tag Getter
			Get
			  return App.ConfigValue("ControllerApi.AuthKeyValue")
			End Get
		#tag EndGetter
		Private ControllerApiAuthKeyValue As String
	#tag EndComputedProperty

	#tag ComputedProperty, Flags = &h21
		#tag Getter
			Get
			  Var url As String = App.ConfigValue("ControllerApi.Url")
			  If url.EndsWith("/") Then
			    Return url.Left(url.Length-1)
			  End
			  Return url
			End Get
		#tag EndGetter
		Private ControllerApiUrl As String
	#tag EndComputedProperty


	#tag Constant, Name = kControllerApiAuthKeyHeaderName, Type = String, Dynamic = False, Default = \"X-AUTH-KEY", Scope = Public
	#tag EndConstant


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
