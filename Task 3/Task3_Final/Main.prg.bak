#define INFEED_PRESENT 18
#define TOKEN_BOX 19
#define BLOCK_BOX 20
#define TOKEN_STOCK 21
#define BLOCK_STOCK 22
#define nozzle 8
#define TOKEN_CILINDER 11
#define BLOCK_CILINDER 10
#define STACK_STEP 6   ' mm entre piezas apiladas
#define BOX_WAIT 3    ' segundos que espera a que el block llegue al sensor

Global Preserve Integer tokenRestocks
Global Preserve Integer blockRestocks
Global Integer MAX_RESTOCK
Global Integer StartReq, StopReq, HomeReq
Global Integer HmiStatus, AlarmCode
Global Integer FaultActive, FaultReset
' HmiStatus: 0 IDLE, 1 RUNNING, 2 PAUSED, 3 CALL MANAGER, 4 WAITING INPUT
' AlarmCode:   0 OK, 1 TOKEN RESTOCK EMPTY, 2 BLOCK RESTOCK EMPTY,
'              3 BLOCK NOT CLEARED, 4 TOKEN STOCK NOT DETECTED, 5 BLOCK STOCK NOT DETECTED

' Main
Function main
	Motor On
	Power High
	Speed 50
	Accel 50, 50
	SpeedS 100
	AccelS 500, 500
	MAX_RESTOCK = 3
	HmiStatus = 0
	AlarmCode = 0
	StartReq = 0
	StopReq = 0
	HomeReq = 0
	FaultActive = 0
	FaultReset = 0

	Xqt 2, HMI_Task, NoPause

	Go safe
	Do
		If HomeReq = 1 Then
			HomeReq = 0
			Go safe
		EndIf
		If StartReq = 1 Then
			HmiStatus = 4
			StartReq = 0
			StopReq = 0
			Xqt 3, Run_Cycle
		EndIf
		If StopReq = 1 Then
			Wait 0.3                ' deja que el robot termine de frenar
			Go safe
			HmiStatus = 0
			StopReq = 0
		EndIf
		Wait 0.1
	Loop
Fend

'Ciclo de trabajo (tarea 3, se termina con Quit)
Function Run_Cycle
	Go safe
	Do
		HmiStatus = 4
		If check_Input(10) Then
			HmiStatus = 1
			take_Input
			check_Box
		EndIf
	Loop
Fend

' Tarea de fondo: botones del HMI y estado 
Function HMI_Task
	Integer rstPrev, prevStatus
	rstPrev = 0
	prevStatus = 0
	Do
		If Sw(513) = On And HmiStatus = 0 Then
			StartReq = 1
		EndIf

		' STOP: corta la tarea del ciclo al instante
		If Sw(514) = On And StopReq = 0 And HmiStatus <> 0 Then
			If HmiStatus = 2 Then
				Cont
			EndIf
			Quit 3
			Off TOKEN_CILINDER
			Off BLOCK_CILINDER
			FaultActive = 0
			AlarmCode = 0
			StopReq = 1
		EndIf

		' PAUSE: frena el robot al instante
		If Sw(515) = On And (HmiStatus = 1 Or HmiStatus = 4) Then
			prevStatus = HmiStatus
			Pause
			HmiStatus = 2
		EndIf

		' CONTINUE
		If Sw(516) = On And HmiStatus = 2 Then
			Cont
			HmiStatus = prevStatus
		EndIf

		If Sw(517) = On And HmiStatus = 0 Then
			HomeReq = 1
		EndIf

		' RESET: libera una falla, o reinicia los restocks si no hay falla
		If Sw(518) = On Then
			If rstPrev = 0 Then
				If FaultActive = 1 Then
					FaultReset = 1
				Else
					Reset_Restocks
				EndIf
			EndIf
			rstPrev = 1
		Else
			rstPrev = 0
		EndIf

		OutW 32, HmiStatus
		OutW 33, AlarmCode
		OutW 34, MAX_RESTOCK - tokenRestocks
		OutW 35, MAX_RESTOCK - blockRestocks
		Wait 0.05
	Loop
Fend

Function Reset_Restocks
	tokenRestocks = 0
	blockRestocks = 0
	If FaultActive = 0 Then
		AlarmCode = 0
	EndIf
Fend

' Input 
Function check_Input(timeoutSec As Integer) As Boolean
	Integer i
	check_Input = False
	For i = 1 To timeoutSec * 10
		If Sw(INFEED_PRESENT) = On Then
			check_Input = True
			Exit Function
		EndIf
		Wait 0.1
	Next i
Fend

Function take_Input
	Move Infeed +Z(+150)
	Move Infeed
	On nozzle
	Wait 0.5
	Move Infeed +Z(+150)
	Go Box_Point +Z(+10)
	Move Box_Point
	Off nozzle
	Wait 0.5
	Move Box_Point +Z(+10)
Fend

'Box check
Function check_Box
	Integer i
	For i = 1 To BOX_WAIT * 100
		If Sw(BLOCK_BOX) = On Then
			Wait 0.2                ' que termine de asentarse
			remove_Block
			If Sw(BLOCK_BOX) = On Then
				Wait_Fault 3        ' el block no salio de la posicion
				Exit Function
			EndIf
			check_Block_Stock
			Exit Function
		EndIf
		Wait 0.01
	Next i
	check_Token_Stock               ' no hubo block: es token
Fend

Function remove_Block
	Go Grab_Block +Z(+100)
	Move Grab_Block
	On nozzle
	Wait 0.5
	Move Grab_Block +Z(+30)
	Go Block_Side +Z(+10)
	Move Block_Side
	Off nozzle
	Wait 0.5
	Move Block_Side +Z(+100)
	Go safe
Fend

' ===== Tokens =====
Function check_Token_Stock
	If Sw(TOKEN_STOCK) = Off Then
		Token_Re
		Wait 0.5
	EndIf
	If Sw(TOKEN_STOCK) = On Then
		On TOKEN_CILINDER
		Wait 0.5
		Off TOKEN_CILINDER
		give_Token_Prize
	Else
		Wait_Fault 4
	EndIf
Fend

Function give_Token_Prize
	Go safe
	Go TOKEN_PRIZE +Y(10) +Z(+10)
	Move TOKEN_PRIZE
	On nozzle
	Wait 0.5
	Move TOKEN_PRIZE +Z(+65)
	Go Prize +Z(+10)
	Move Prize
	Off nozzle
	Wait 0.5
	Move Prize +Z(+10)
	Go safe
Fend

Function Token_Re
	Real zOff

	If tokenRestocks >= MAX_RESTOCK Then
		HmiStatus = 3
		AlarmCode = 1
		Do While tokenRestocks >= MAX_RESTOCK
			Wait 0.5
		Loop
		HmiStatus = 1
	EndIf

	zOff = Restock_Offset(tokenRestocks)   ' calcular ANTES de incrementar

	Go safe
	Go TOKEN_RESTOCK +Z(zOff + 50)
	Move TOKEN_RESTOCK +Z(zOff)
	On nozzle
	Wait 0.5
	Move TOKEN_RESTOCK +Z(zOff + 150)
	Go TOKEN_PRIZE_RESTOCK +Z(30)
	Move TOKEN_PRIZE_RESTOCK
	Off nozzle
	Wait 0.5
	Move TOKEN_PRIZE_RESTOCK +Z(10)
	Go safe

	tokenRestocks = tokenRestocks + 1
	If tokenRestocks = MAX_RESTOCK Then
		AlarmCode = 1
	EndIf
Fend

' ===== Blocks =====
Function check_Block_Stock
	If Sw(BLOCK_STOCK) = Off Then
		Block_Re
		Wait 0.5
	EndIf
	If Sw(BLOCK_STOCK) = On Then
		On BLOCK_CILINDER
		Wait 0.5
		Off BLOCK_CILINDER
		give_Block_Prize
	Else
		Wait_Fault 5
	EndIf
Fend

Function give_Block_Prize
	Go safe
	Go BLOCK_PRIZE +Y(+10) +Z(+10)
	Move BLOCK_PRIZE
	On nozzle
	Wait 0.5
	Move BLOCK_PRIZE +Z(+65)
	Go Prize +Z(+10)
	Move Prize
	Off nozzle
	Wait 0.5
	Move Prize +Z(+10)
	Go safe
Fend

Function Block_Re
	Real zOff

	If blockRestocks >= MAX_RESTOCK Then
		HmiStatus = 3
		AlarmCode = 2
		Do While blockRestocks >= MAX_RESTOCK
			Wait 0.5
		Loop
		HmiStatus = 1
	EndIf

	zOff = Restock_Offset(blockRestocks)
	Go safe
	Go BLOCK_RESTOCK +Z(zOff + 50)
	Move BLOCK_RESTOCK +Z(zOff)
	On nozzle
	Wait 0.5
	Move BLOCK_RESTOCK +Z(zOff + 150)
	Go BLOCK_PRIZE_RESTOCK +Z(30)
	Move BLOCK_PRIZE_RESTOCK
	Off nozzle
	Wait 0.5
	Move BLOCK_PRIZE_RESTOCK +Z(10)
	Go safe

	blockRestocks = blockRestocks + 1
	If blockRestocks = MAX_RESTOCK Then
		AlarmCode = 2
	EndIf
Fend

Function Restock_Offset(count As Integer) As Real
	Integer pos
	pos = MAX_RESTOCK - 1 - count
	If pos < 0 Then
		pos = 0
	EndIf
	Restock_Offset = pos * STACK_STEP
Fend

'Falla: espera Reset del HMI
Function Wait_Fault(code As Integer)
	Go safe
	FaultReset = 0
	FaultActive = 1
	AlarmCode = code
	HmiStatus = 3
	Do While FaultReset = 0
		Wait 0.1
	Loop
	FaultActive = 0
	FaultReset = 0
	AlarmCode = 0
	HmiStatus = 1
Fend
