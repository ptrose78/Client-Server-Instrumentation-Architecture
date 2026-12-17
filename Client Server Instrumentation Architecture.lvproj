<?xml version='1.0' encoding='UTF-8'?>
<Project Type="Project" LVVersion="26008000">
	<Property Name="Localized" Type="Str">Don't Localize</Property>
	<Property Name="NI.LV.All.SaveVersion" Type="Str">Editor Version</Property>
	<Property Name="NI.LV.All.SourceOnly" Type="Bool">true</Property>
	<Property Name="SMProvider.SMVersion" Type="Int">201310</Property>
	<Item Name="My Computer" Type="My Computer">
		<Property Name="IOScan.Faults" Type="Str"></Property>
		<Property Name="IOScan.NetVarPeriod" Type="UInt">100</Property>
		<Property Name="IOScan.NetWatchdogEnabled" Type="Bool">false</Property>
		<Property Name="IOScan.Period" Type="UInt">10000</Property>
		<Property Name="IOScan.PowerupMode" Type="UInt">0</Property>
		<Property Name="IOScan.Priority" Type="UInt">9</Property>
		<Property Name="IOScan.ReportModeConflict" Type="Bool">true</Property>
		<Property Name="IOScan.StartEngineOnDeploy" Type="Bool">false</Property>
		<Property Name="NI.SortType" Type="Int">3</Property>
		<Property Name="server.app.propertiesEnabled" Type="Bool">true</Property>
		<Property Name="server.control.propertiesEnabled" Type="Bool">true</Property>
		<Property Name="server.tcp.enabled" Type="Bool">false</Property>
		<Property Name="server.tcp.port" Type="Int">0</Property>
		<Property Name="server.tcp.serviceName" Type="Str">My Computer/VI Server</Property>
		<Property Name="server.tcp.serviceName.default" Type="Str">My Computer/VI Server</Property>
		<Property Name="server.vi.callsEnabled" Type="Bool">true</Property>
		<Property Name="server.vi.propertiesEnabled" Type="Bool">true</Property>
		<Property Name="specify.custom.address" Type="Bool">false</Property>
		<Item Name="Examples" Type="Folder">
			<Item Name="Simple TCP - Client.vi" Type="VI" URL="../Examples/Simple TCP - Client.vi"/>
			<Item Name="Simple TCP - Server.vi" Type="VI" URL="../Examples/Simple TCP - Server.vi"/>
			<Item Name="Simple TCP.aliases" Type="Document" URL="../examples/Simple TCP.aliases"/>
			<Item Name="Simple TCP.lvlps" Type="Document" URL="../examples/Simple TCP.lvlps"/>
			<Item Name="Simple TCP.lvproj" Type="Document" URL="../examples/Simple TCP.lvproj"/>
		</Item>
		<Item Name="Client" Type="Folder">
			<Item Name="Client.vi" Type="VI" URL="../Client/Client.vi"/>
			<Item Name="Read Client Config.vi" Type="VI" URL="../Client/Read Client Config.vi"/>
			<Item Name="ClientConfig.ini" Type="Document" URL="../Client/ClientConfig.ini"/>
		</Item>
		<Item Name="Instrument Servers" Type="Folder">
			<Item Name="Agilent 34401 Server" Type="Folder">
				<Item Name="controls" Type="Folder">
					<Item Name="Agilent Settings Cluster.ctl" Type="VI" URL="../Instrument Servers/Agilent 34401/controls/Agilent Settings Cluster.ctl"/>
				</Item>
				<Item Name="Agilent 34401 Server.vi" Type="VI" URL="../Instrument Servers/Agilent 34401/Agilent 34401 Server.vi"/>
				<Item Name="Agilent Timer Server.vi" Type="VI" URL="../Instrument Servers/Agilent 34401/Agilent Timer Server.vi"/>
				<Item Name="ServerConfig.ini" Type="Document" URL="../Instrument Servers/Agilent 34401/ServerConfig.ini"/>
			</Item>
			<Item Name="Common" Type="Folder">
				<Item Name="Read Server Config.vi" Type="VI" URL="../Instrument Servers/Common/Read Server Config.vi"/>
			</Item>
			<Item Name="Modbus Server" Type="Folder">
				<Item Name="Modbus Server.vi" Type="VI" URL="../Instrument Servers/Modbus/Modbus Server.vi"/>
				<Item Name="Modbus Timer Server.vi" Type="VI" URL="../Instrument Servers/Modbus/Modbus Timer Server.vi"/>
				<Item Name="ServerConfig.ini" Type="Document" URL="../Instrument Servers/Modbus/ServerConfig.ini"/>
			</Item>
		</Item>
		<Item Name="Instrumentation Drivers" Type="Folder">
			<Item Name="Agilent" Type="Folder">
				<Item Name="Examples" Type="Folder">
					<Item Name="Agilent 34401 Acquire and Chart - External Triggered.vi" Type="VI" URL="../instrumentation drivers/Agilent/Examples/Agilent 34401 Acquire and Chart - External Triggered.vi"/>
				</Item>
				<Item Name="Private" Type="Folder"/>
				<Item Name="Public" Type="Folder">
					<Item Name="Configure" Type="Folder">
						<Item Name="Low Level" Type="Folder"/>
					</Item>
					<Item Name="Data" Type="Folder">
						<Item Name="Low Level" Type="Folder"/>
					</Item>
					<Item Name="Obsolete" Type="Folder"/>
					<Item Name="Utility" Type="Folder"/>
				</Item>
				<Item Name="Agilent 34401.lvlib" Type="Library" URL="../instrumentation drivers/Agilent/Agilent 34401.lvlib"/>
			</Item>
			<Item Name="Modbus" Type="Folder">
				<Item Name="Modbus - driver.vi" Type="VI" URL="../Instrumentation Drivers/Modbus/Modbus - driver.vi"/>
			</Item>
		</Item>
		<Item Name="Shared" Type="Folder">
			<Property Name="NI.SortType" Type="Int">3</Property>
			<Item Name="Acquisition" Type="Folder">
				<Item Name="Acquire Data.vi" Type="VI" URL="../Shared/Acquistion/Acquire Data.vi"/>
			</Item>
			<Item Name="Communication" Type="Folder">
				<Item Name="Build JSON Message.vi" Type="VI" URL="../Shared/Communication/Build JSON Message.vi"/>
				<Item Name="Build TCP Message.vi" Type="VI" URL="../Shared/Communication/Build TCP Message.vi"/>
				<Item Name="Connected Logic.vi" Type="VI" URL="../Shared/Communication/Connected Logic.vi"/>
				<Item Name="Create Instrument Connection Manager.vi" Type="VI" URL="../Shared/Communication/Create Instrument Connection Manager.vi"/>
				<Item Name="Instrument Connection Manager.vi" Type="VI" URL="../Shared/Communication/Instrument Connection Manager.vi"/>
				<Item Name="Read Exact Bytes.vi" Type="VI" URL="../Shared/Communication/Read Exact Bytes.vi"/>
				<Item Name="Read TCP Message.vi" Type="VI" URL="../Shared/Communication/Read TCP Message.vi"/>
				<Item Name="Send Measurement.vi" Type="VI" URL="../Shared/Communication/Send Measurement.vi"/>
				<Item Name="TCP Connection Handler.vi" Type="VI" URL="../Shared/Communication/TCP Connection Handler.vi"/>
				<Item Name="Transform Queues.vi" Type="VI" URL="../Shared/Type Definitions/Communication/Transform Queues.vi"/>
				<Item Name="Write Exact Bytes.vi" Type="VI" URL="../Shared/Communication/Write Exact Bytes.vi"/>
				<Item Name="Write TCP Message.vi" Type="VI" URL="../Shared/Communication/Write TCP Message.vi"/>
			</Item>
			<Item Name="Error Handling" Type="Folder">
				<Item Name="Check Loop Error.vi" Type="VI" URL="../Shared/Error Handling/Check Loop Error.vi"/>
				<Item Name="Error Handler - Event Handling Loop.vi" Type="VI" URL="../Shared/Error Handling/Error Handler - Event Handling Loop.vi"/>
				<Item Name="Error Handler - Message Handling Loop.vi" Type="VI" URL="../Shared/Error Handling/Error Handler - Message Handling Loop.vi"/>
				<Item Name="Error Handler -TCP Write and Read Handling Loops.vi" Type="VI" URL="../Shared/Error Handling/Error Handler -TCP Write and Read Handling Loops.vi"/>
			</Item>
			<Item Name="Heartbeat" Type="Folder">
				<Item Name="Client Heartbeat Scheduler.vi" Type="VI" URL="../Shared/Heartbeat/Client Heartbeat Scheduler.vi"/>
				<Item Name="Client Heartbeat Watchdog.vi" Type="VI" URL="../Shared/Heartbeat/Client Heartbeat Watchdog.vi"/>
			</Item>
			<Item Name="Helpers" Type="Folder">
				<Item Name="Calculate Substring.vi" Type="VI" URL="../Shared/Helpers/Calculate Substring.vi"/>
			</Item>
			<Item Name="Messaging" Type="Folder">
				<Item Name="Message Queue.lvlib" Type="Library" URL="../Shared/Messaging/Message Queue.lvlib"/>
				<Item Name="User Event - Stop.lvlib" Type="Library" URL="../Shared/Messaging/User Event - Stop/User Event - Stop.lvlib"/>
			</Item>
			<Item Name="Timing" Type="Folder">
				<Item Name="Timer.vi" Type="VI" URL="../Shared/Timing/Timer.vi"/>
				<Item Name="Timer Done Logic.vi" Type="VI" URL="../Shared/Timing/Timer Done Logic.vi"/>
				<Item Name="Timer Server.vi" Type="VI" URL="../Shared/Timing/Timer Server.vi"/>
			</Item>
			<Item Name="Type Definitions" Type="Folder">
				<Item Name="Enums" Type="Folder">
					<Item Name="Connection States.ctl" Type="VI" URL="../Shared/Type Definitions/Enums/Connection States.ctl"/>
					<Item Name="Connection Manager Message Type.ctl" Type="VI" URL="../Shared/Type Definitions/Enums/Connection Manager Message Type.ctl"/>
					<Item Name="Instrument Manager Status.ctl" Type="VI" URL="../Shared/Type Definitions/Enums/Instrument Manager Status.ctl"/>
					<Item Name="Real or Simulation Mode.ctl" Type="VI" URL="../Shared/Type Definitions/Enums/Real or Simulation Mode.ctl"/>
					<Item Name="Timer Status.ctl" Type="VI" URL="../Shared/Type Definitions/Enums/Timer Status.ctl"/>
					<Item Name="TCP Operations.ctl" Type="VI" URL="../Shared/Type Definitions/Enums/TCP Operations.ctl"/>
				</Item>
				<Item Name="State" Type="Folder">
					<Item Name="Instrument Connection State.ctl" Type="VI" URL="../Shared/Type Definitions/State/Instrument Connection State.ctl"/>
					<Item Name="Server Connection State.ctl" Type="VI" URL="../Shared/Type Definitions/State/Server Connection State.ctl"/>
				</Item>
				<Item Name="Configuration" Type="Folder">
					<Item Name="Acquisition Configuration.ctl" Type="VI" URL="../Shared/Type Definitions/Configuration/Acquisition Configuration.ctl"/>
					<Item Name="Client Configuration.ctl" Type="VI" URL="../Shared/Type Definitions/Configuration/Client Configuration.ctl"/>
					<Item Name="Instrument Configuration.ctl" Type="VI" URL="../Shared/Type Definitions/Configuration/Instrument Configuration.ctl"/>
					<Item Name="Server Network Configuration.ctl" Type="VI" URL="../Shared/Type Definitions/Configuration/Server Network Configuration.ctl"/>
					<Item Name="Instrument Hardware Configuration.ctl" Type="VI" URL="../Shared/Type Definitions/Configuration/Instrument Hardware Configuration.ctl"/>
					<Item Name="Server Configuration.ctl" Type="VI" URL="../Shared/Type Definitions/Configuration/Server Configuration.ctl"/>
				</Item>
				<Item Name="Communication" Type="Folder">
					<Item Name="JSON Cluster.ctl" Type="VI" URL="../Shared/Type Definitions/Communication/JSON Cluster.ctl"/>
					<Item Name="Measurements Array.ctl" Type="VI" URL="../Shared/Type Definitions/Communication/Measurements Array.ctl"/>
					<Item Name="Connection Manager Message Data.ctl" Type="VI" URL="../Shared/Type Definitions/Enums/Connection Manager Message Data.ctl"/>
					<Item Name="Instrument Queues.ctl" Type="VI" URL="../Shared/Type Definitions/Communication/Instrument Queues.ctl"/>
				</Item>
				<Item Name="Message Data.ctl" Type="VI" URL="../Shared/Type Definitions/Communication/Message Data.ctl"/>
				<Item Name="Message Queues Cluster.ctl" Type="VI" URL="../Shared/Type Definitions/Communication/Message Queues Cluster.ctl"/>
			</Item>
			<Item Name="Database" Type="Folder">
				<Item Name="UDAL.lvlib" Type="Library" URL="../Shared/Database/UDAL.lvlib"/>
			</Item>
		</Item>
		<Item Name="Project Documentation" Type="Folder">
			<Property Name="NI.SortType" Type="Int">3</Property>
			<Item Name="Documentation Images" Type="Folder">
				<Property Name="NI.SortType" Type="Int">0</Property>
				<Item Name="loc_access_task_data.png" Type="Document" URL="../documentation/loc_access_task_data.png"/>
				<Item Name="loc_bundle_new_button_ref.png" Type="Document" URL="../documentation/loc_bundle_new_button_ref.png"/>
				<Item Name="loc_convert_variant.png" Type="Document" URL="../documentation/loc_convert_variant.png"/>
				<Item Name="loc_create_two_queues.png" Type="Document" URL="../documentation/loc_create_two_queues.png"/>
				<Item Name="loc_disable_new_button.png" Type="Document" URL="../documentation/loc_disable_new_button.png"/>
				<Item Name="loc_enqueue_generic_message.png" Type="Document" URL="../documentation/loc_enqueue_generic_message.png"/>
				<Item Name="loc_enqueue_message_with_data.png" Type="Document" URL="../documentation/loc_enqueue_message_with_data.png"/>
				<Item Name="loc_enqueue_priority_message.png" Type="Document" URL="../documentation/loc_enqueue_priority_message.png"/>
				<Item Name="loc_exit_message.png" Type="Document" URL="../documentation/loc_exit_message.png"/>
				<Item Name="loc_message_queue_wire.png" Type="Document" URL="../documentation/loc_message_queue_wire.png"/>
				<Item Name="loc_new_message_diagram.png" Type="Document" URL="../documentation/loc_new_message_diagram.png"/>
				<Item Name="loc_new_task_loop.png" Type="Document" URL="../documentation/loc_new_task_loop.png"/>
				<Item Name="loc_new_task_typedef.png" Type="Document" URL="../documentation/loc_new_task_typedef.png"/>
				<Item Name="loc_open_msg_queue_typedef.png" Type="Document" URL="../documentation/loc_open_msg_queue_typedef.png"/>
				<Item Name="loc_qmh_ignore_errors.png" Type="Document" URL="../documentation/loc_qmh_ignore_errors.png"/>
				<Item Name="loc_queued_message_handler.gif" Type="Document" URL="../documentation/loc_queued_message_handler.gif"/>
				<Item Name="loc_stop_new_mhl.png" Type="Document" URL="../documentation/loc_stop_new_mhl.png"/>
				<Item Name="loc_stop_task.png" Type="Document" URL="../documentation/loc_stop_task.png"/>
				<Item Name="loc_ui_data.png" Type="Document" URL="../documentation/loc_ui_data.png"/>
				<Item Name="loc_value_change_event.png" Type="Document" URL="../documentation/loc_value_change_event.png"/>
				<Item Name="noloc_note.png" Type="Document" URL="../documentation/noloc_note.png"/>
				<Item Name="noloc_tip.png" Type="Document" URL="../documentation/noloc_tip.png"/>
			</Item>
			<Item Name="Queued Message Handler Documentation.html" Type="Document" URL="../documentation/Queued Message Handler Documentation.html"/>
		</Item>
		<Item Name="Third Party" Type="Folder">
			<Item Name="Modbus Master-master" Type="Folder">
				<Item Name="Documentation" Type="Folder">
					<Item Name="MB Master-EULA.txt" Type="Document" URL="../Third Party/Modbus Master-master/Documentation/MB Master-EULA.txt"/>
					<Item Name="MB_Master - User Guide.docx" Type="Document" URL="../Third Party/Modbus Master-master/Documentation/MB_Master - User Guide.docx"/>
					<Item Name="MB_Master - User Guide.pdf" Type="Document" URL="../Third Party/Modbus Master-master/Documentation/MB_Master - User Guide.pdf"/>
					<Item Name="MB_Master.vi" Type="VI" URL="../Third Party/Modbus Master-master/Documentation/MB_Master.vi"/>
					<Item Name="ReadMe.txt" Type="Document" URL="../Third Party/Modbus Master-master/Documentation/ReadMe.txt"/>
				</Item>
				<Item Name="Examples" Type="Folder">
					<Item Name="MB_Master Comm Tester.vi" Type="VI" URL="../Third Party/Modbus Master-master/Examples/MB_Master Comm Tester.vi"/>
					<Item Name="MB_Master Multiple Sessions.vi" Type="VI" URL="../Third Party/Modbus Master-master/Examples/MB_Master Multiple Sessions.vi"/>
					<Item Name="MB_Master Simple Serial.vi" Type="VI" URL="../Third Party/Modbus Master-master/Examples/MB_Master Simple Serial.vi"/>
					<Item Name="Plasmionique-MB Master.bin3" Type="Document" URL="../Third Party/Modbus Master-master/Examples/Plasmionique-MB Master.bin3"/>
				</Item>
				<Item Name="MB_ADU" Type="Folder"/>
				<Item Name="MB_ADU_ASCII" Type="Folder"/>
				<Item Name="MB_ADU_RTU" Type="Folder"/>
				<Item Name="MB_ADU_Serial" Type="Folder"/>
				<Item Name="MB_ADU_TCP" Type="Folder"/>
				<Item Name="MB_Master" Type="Folder"/>
				<Item Name="MB_Master_Serial" Type="Folder"/>
				<Item Name="MB_Master_TCP" Type="Folder">
					<Item Name="Tester.vi" Type="VI" URL="../Third Party/Modbus Master-master/MB_Master_TCP/Tester.vi"/>
				</Item>
				<Item Name="MB_PDU" Type="Folder"/>
				<Item Name="MB_VISA_Lock" Type="Folder">
					<Item Name="MB_VISA_Lock.lvlib" Type="Library" URL="../Third Party/Modbus Master-master/MB_VISA_Lock/MB_VISA_Lock.lvlib"/>
				</Item>
				<Item Name="Tools" Type="Folder">
					<Item Name="Modbus Comm Tester.vi" Type="VI" URL="../Third Party/Modbus Master-master/Tools/Modbus Comm Tester.vi"/>
					<Item Name="Transaction ID Test.vi" Type="VI" URL="../Third Party/Modbus Master-master/Tools/Transaction ID Test.vi"/>
				</Item>
				<Item Name="LICENSE" Type="Document" URL="../Third Party/Modbus Master-master/LICENSE"/>
				<Item Name="MB Master.aliases" Type="Document" URL="../Third Party/Modbus Master-master/MB Master.aliases"/>
				<Item Name="MB Master.lvlib" Type="Library" URL="../Third Party/Modbus Master-master/MB Master.lvlib"/>
				<Item Name="MB Master.lvlps" Type="Document" URL="../Third Party/Modbus Master-master/MB Master.lvlps"/>
				<Item Name="MB Master.lvproj" Type="Document" URL="../Third Party/Modbus Master-master/MB Master.lvproj"/>
				<Item Name="MB Master.vipb" Type="Document" URL="../Third Party/Modbus Master-master/MB Master.vipb"/>
				<Item Name="Plasmionique-MB Master-errors.txt" Type="Document" URL="../Third Party/Modbus Master-master/Plasmionique-MB Master-errors.txt"/>
				<Item Name="README.md" Type="Document" URL="../Third Party/Modbus Master-master/README.md"/>
			</Item>
		</Item>
		<Item Name="Tests" Type="Folder">
			<Item Name="Test - Build JSON Message.vi" Type="VI" URL="../Tests/Test - Build JSON Message.vi"/>
		</Item>
		<Item Name="Sandbox" Type="Folder">
			<Item Name="Sandbox - TCP Connection Handler.vi" Type="VI" URL="../Sandbox/Sandbox - TCP Connection Handler.vi"/>
			<Item Name="Sandbox - Write TCP Message.vi" Type="VI" URL="../Sandbox/Sandbox - Write TCP Message.vi"/>
			<Item Name="Sandbox - Read TCP Message.vi" Type="VI" URL="../Sandbox/Sandbox - Read TCP Message.vi"/>
			<Item Name="Sandbox - Read Exact Bytes.vi" Type="VI" URL="../Sandbox/Sandbox - Read Exact Bytes.vi"/>
			<Item Name="Sandbox - Write Exact Bytes.vi" Type="VI" URL="../Sandbox/Sandbox - Write Exact Bytes.vi"/>
			<Item Name="Sandbox - Junk.vi" Type="VI" URL="../Sandbox/Sandbox - Junk.vi"/>
		</Item>
		<Item Name="Data" Type="Folder">
			<Item Name="Data.sqlite" Type="Document" URL="../Data/Data.sqlite"/>
		</Item>
		<Item Name="Dependencies" Type="Dependencies"/>
		<Item Name="Build Specifications" Type="Build">
			<Item Name="Main Application" Type="EXE">
				<Property Name="App_copyErrors" Type="Bool">true</Property>
				<Property Name="App_INI_aliasGUID" Type="Str">{51D186D8-2FD9-4F4B-8F36-40D68E57FFBC}</Property>
				<Property Name="App_INI_GUID" Type="Str">{F8BAE070-8383-465E-800B-3DF9D752A65B}</Property>
				<Property Name="App_serverConfig.httpPort" Type="Int">8002</Property>
				<Property Name="App_serverType" Type="Int">1</Property>
				<Property Name="Bld_buildCacheID" Type="Str">{96FCFFEE-92FF-41D7-8A5C-2E1B7D4F08B1}</Property>
				<Property Name="Bld_buildSpecName" Type="Str">Main Application</Property>
				<Property Name="Bld_excludeLibraryItems" Type="Bool">true</Property>
				<Property Name="Bld_excludePolymorphicVIs" Type="Bool">true</Property>
				<Property Name="Bld_localDestDir" Type="Path">../builds/NI_AB_PROJECTNAME/Main Application</Property>
				<Property Name="Bld_localDestDirType" Type="Str">relativeToCommon</Property>
				<Property Name="Bld_modifyLibraryFile" Type="Bool">true</Property>
				<Property Name="Bld_previewCacheID" Type="Str">{9236DFC5-A1BE-45C5-93F4-A12737594CB8}</Property>
				<Property Name="Bld_version.major" Type="Int">1</Property>
				<Property Name="Destination[0].destName" Type="Str">Main.exe</Property>
				<Property Name="Destination[0].path" Type="Path">../builds/NI_AB_PROJECTNAME/Main Application/Main.exe</Property>
				<Property Name="Destination[0].preserveHierarchy" Type="Bool">true</Property>
				<Property Name="Destination[0].type" Type="Str">App</Property>
				<Property Name="Destination[1].destName" Type="Str">Support Directory</Property>
				<Property Name="Destination[1].path" Type="Path">../builds/NI_AB_PROJECTNAME/Main Application/data</Property>
				<Property Name="DestinationCount" Type="Int">2</Property>
				<Property Name="Source[0].itemID" Type="Str">{E7BFF366-DAB8-43B4-AA23-0662F14B8EC9}</Property>
				<Property Name="Source[0].type" Type="Str">Container</Property>
				<Property Name="Source[1].destinationIndex" Type="Int">0</Property>
				<Property Name="Source[1].itemID" Type="Ref"></Property>
				<Property Name="Source[1].sourceInclusion" Type="Str">TopLevel</Property>
				<Property Name="Source[1].type" Type="Str">VI</Property>
				<Property Name="SourceCount" Type="Int">2</Property>
				<Property Name="TgtF_fileDescription" Type="Str">Main Application</Property>
				<Property Name="TgtF_internalName" Type="Str">Main Application</Property>
				<Property Name="TgtF_legalCopyright" Type="Str">Copyright © 2012 </Property>
				<Property Name="TgtF_productName" Type="Str">Main Application</Property>
				<Property Name="TgtF_targetfileGUID" Type="Str">{8D31CF1E-BFEE-4FAB-AC90-991853A95B09}</Property>
				<Property Name="TgtF_targetfileName" Type="Str">Main.exe</Property>
			</Item>
		</Item>
	</Item>
</Project>
