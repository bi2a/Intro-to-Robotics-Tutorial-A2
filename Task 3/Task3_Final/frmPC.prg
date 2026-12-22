Function frmPC_btnStart_Click(Sender$ As String)
	If ControlMode <> 1 Then

		Exit Function

	EndIf
	
	If RobotStatus <> 0 Then

		Print "Robot not ready"
		Exit Function
	EndIf
	
 	StartRequest = 1
Fend

Function frmPC_btnStop_Click(Sender$ As String)
	If ControlMode <> 1 Then

		Exit Function

	EndIf

	
	StopRequest = 1
Fend

Function frmPC_btnPause_Click(Sender$ As String)
	Pause
Fend

Function frmPC_btnContinue_Click(Sender$ As String)
	Cont
Fend

