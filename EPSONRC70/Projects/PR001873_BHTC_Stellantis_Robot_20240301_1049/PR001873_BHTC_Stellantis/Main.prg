Function main
	Print "Program started."
	Call init
	LoadPoints "Points1.pts"
	
	Off InStart
	Off InLabeling
	Off InLeftDut
	Off InRightDut
	Off NotInValidPos
		
	Print "Waiting for command..."
	Do
		If Sw(nGoWait) = True Then
			Call goStart
		ElseIf Sw(nPickUpLeftDut) = True Then
			Call goPickUpLeft
		ElseIf Sw(nPickUpRightDut) = True Then
			Call goPickUpRight
		ElseIf Sw(nGoToLabeling) = True Then
			Call goLabeling
		EndIf
	Loop
Fend
Function init
	Motor On
	Power High
	
	Weight 2.00 'Tool weight in kg
	'Inertia 0.2, 0 'Mass moment of inertia [kg/m2], Eccentricity of the tool [mm]
		
	Speed 90 'Speed for ptp movements [%](0..100)
	Accel 70, 70 'Acceleration for ptp movements [%](0..100)
	
	SpeedS 1000 'Speed for interpolated movements [mm/s](0..2000)
	AccelS 20000, 20000 'Acceleration for interpolated movements [mm/s2](0..25000)
	
	SpeedR 360  'Speed for radius movement [deg/s](0..1120)
	AccelR 2000 'Acceleration for radius movement [deg/s2](0..5000)
Fend
Function goStart
	If Oport(InLeftDut) = True Or MemSw(memInLeftDut) = True Then
		Off InLabeling
		Off InLeftDut
		Off InRightDut
		Speed 30
		Go StartPos
		On InStart
		Wait Sw(nGoWait) = False
		MemOff memInLeftDut
	ElseIf (InLabeling) = True Then
		Off InLabeling
		Off InLeftDut
		Off InRightDut
		CP On
			Speed 30
			Jump LeftDutMedianPos
			Go StartPos
		CP Off
		On InStart
		Wait Sw(nGoWait) = False
		MemOff memInLeftDut
	Else
		Off InLabeling
		Off InLeftDut
		Off InRightDut
		Speed 30
		Jump StartPos
		On InStart
		Wait Sw(nGoWait) = False
	EndIf
Fend
Function goPickUpLeft
	CP On
		If Oport(InStart) = True Or MemSw(memInStart) = True Then
			MemOn memInStart
			Off InStart
	    	Off InLabeling
			Off InLeftDut
			Off InRightDut
			
			Speed 100
			Go LeftDutPos +Z(30)
			Speed 5
			Go LeftDutPos
			On InLeftDut
			MemOff memInStart
		ElseIf Oport(InLabeling) = True Or MemSw(memInLabeling) = True Then
			MemOn memInLabeling
			Off InStart
	    	Off InLabeling
			Off InLeftDut
			Off InRightDut
			
			Speed 100
			Jump LeftDutMedianPos
			Jump LeftDutPos +Z(30)
			Speed 5
			Go LeftDutPos
			On InLeftDut
			MemOff memInLabeling
		ElseIf Oport(InRightDut) = True Or MemSw(memInRightDut) = True Then
			MemOn memInRightDut
			Off InStart
	    	Off InLabeling
			Off InLeftDut
			Off InRightDut
			
			Speed 100
			Jump LeftDutPos +Z(30)
			Speed 5
			Go LeftDutPos
			On InLeftDut
			MemOff memInRightDut
		Else
			Off InStart
	    	Off InLabeling
			On NotInValidPos
		EndIf
		
		Wait Sw(nPickUpLeftDut) = False
		Off NotInValidPos
	CP Off
Fend
Function goPickUpRight
	CP On
		If Oport(InStart) = True Or MemSw(memInStart) = True Then
			MemOn memInStart
			Off InStart
	    	Off InLabeling
			Off InLeftDut
			Off InRightDut
			
			Speed 100
			Go RightDutPos +Z(30)
			Speed 5
			Go RightDutPos
			On InRightDut
			MemOff memInStart
		ElseIf Oport(InLabeling) = True Or MemSw(memInLabeling) = True Then
			MemOn memInLabeling
			Off InStart
	    	Off InLabeling
			Off InLeftDut
			Off InRightDut
			
			Speed 100
			Jump RightDutPos +Z(30)
			Speed 5
			Go RightDutPos
			On InRightDut
			MemOff memInLabeling
		ElseIf Oport(InLeftDut) = True Or MemSw(memInLeftDut) = True Then
			MemOn memInLeftDut
			Off InStart
	    	Off InLabeling
			Off InLeftDut
			Off InRightDut
			
			Speed 100
			Jump RightDutPos +Z(30)
			Speed 5
			Go RightDutPos
			On InRightDut
			MemOff memInLeftDut
		Else
			Off InStart
	    	Off InLabeling
			On NotInValidPos
		EndIf
		
		Wait Sw(nPickUpRightDut) = False
		Off NotInValidPos
	CP Off
Fend
Function goLabeling
	CP On
		If Oport(InLeftDut) = True Then
			Go RealPos +Z(30)
			Speed 100
			Jump LeftDutMedianPos
			Jump LabelingPos +Z(30)
			Speed 5
			Go LabelingPos
			On InLabeling
			Off InStart
			Off InLeftDut
			Off InRightDut
		ElseIf Oport(InRightDut) = True Then
			Go RealPos +Z(30)
			Speed 100
			Jump LabelingPos +Z(30)
			Speed 5
			Go LabelingPos
			On InLabeling
			Off InStart
			Off InLeftDut
			Off InRightDut
		ElseIf Oport(InLabeling) Then
			On InLabeling
			Off InStart
			Off InLeftDut
			Off InRightDut
		ElseIf Oport(InStart) = True Then
			Jump LabelingPos +Z(30)
			Speed 5
			Go LabelingPos
			On InLabeling
			Off InStart
			Off InLeftDut
			Off InRightDut
		Else
			On NotInValidPos
		EndIf
		
		Wait Sw(nGoToLabeling) = False
		Off NotInValidPos
	CP Off
Fend


