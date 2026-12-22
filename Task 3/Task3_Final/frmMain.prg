Function StartScreen_Button1_Click(Sender$ As String)
	If RobotStatus <> 0 Then
		Print "Robot must be idle"
		Exit Function
	EndIf
	
	ControlMode = 0
	
	GShow frmPhysical
	
Fend


Function StartScreen_Button2_Click(Sender$ As String)
	If RobotStatus <> 0 Then

		Print "Robot must be idle"

	 	Exit Function

	EndIf
	
	ControlMode = 1
 
	GShow frmPC
Fend

