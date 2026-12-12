Integer ID1
Integer ID2
Integer StackCount
Integer Tokens1
Integer Blocks1
Integer Tokens2
Integer Blocks2
Integer TokenHeight
Integer BlockHeight

Function main
	Tokens1 = 5
	Blocks1 = 5
	Tokens2 = 5
	Blocks2 = 5
	
	TokenHeight = 6.0
	BlockHeight = 6.0
	
	StackCount = 0
	
	Motor On
	Power High
	Speed 30
	Accel 30, 30
	SpeedS 500
	AccelS 5000
	Tool 1
	
	
	' FEEDER 1
	
	For ID1 = 10 To 1 Step -1
	    If ID1 Mod 2 = 0 Then
	        PickBlocks1()
	    Else
	        PickTokens1()
	    EndIf
	Next
	
	
	' FEEDER 2
	
	For ID2 = 10 To 1 Step -1
	    If ID2 Mod 2 = 0 Then
	        PickBlocks2()
	    Else
	        PickTokens2()
	    EndIf
	Next
	
Fend
Function PickBlocks1
	Print "Picking Block from feeder 1"
	Go Block1_Point +Z(20 + Blocks1 * BlockHeight)
	Go Block1_Point +Z(Blocks1 * BlockHeight - 6.0)
	On 8
	Go Block1_Point +Z(15 + Blocks1 * BlockHeight)
		
	Go Final +Z(20 + StackCount * BlockHeight)
	Move Final +Z(6 + StackCount * BlockHeight)
	Off 8
	
	Go Final +Z(20 + StackCount * BlockHeight)
		
	Blocks1 = Blocks1 - 1
	StackCount = StackCount + 1
Fend
	Function PickTokens1
	    Print "Picking Token from feeder 1"
	
	    Go Token1_Point +Z(20 + Tokens1 * TokenHeight)
		Go Token1_Point +Z(Tokens1 * TokenHeight - 6.0)
		On 8
		Go Token1_Point +Z(15 + Tokens1 * TokenHeight)
		
		Go Final +Z(20 + StackCount * TokenHeight)
	    Move Final +Z(6 + StackCount * TokenHeight)
	    Off 8
		Go Final +Z(20 + StackCount * TokenHeight)
	
	    Tokens1 = Tokens1 - 1
	    StackCount = StackCount + 1
	Fend
	Function PickBlocks2
	    Print "Picking Block from feeder 2"
	
	    Go Block2_Point +Z(20 + Blocks2 * BlockHeight)
		Go Block2_Point +Z(Blocks2 * BlockHeight - 6.0)
		On 8
		Go Block2_Point +Z(15 + Blocks2 * BlockHeight)
		
		Go Final +Z(25 + StackCount * BlockHeight)
	    Move Final +Z(6 + StackCount * BlockHeight)
	    Off 8
		Go Final +Z(25 + StackCount * BlockHeight)
		
	    Blocks2 = Blocks2 - 1
	    StackCount = StackCount + 1
	Fend
	Function PickTokens2
	    Print "Picking Token from feeder 2"
	
	    Go Token2_Point +Z(20 + Tokens2 * TokenHeight)
		Go Token2_Point +Z(Tokens2 * TokenHeight - 6.0)
		On 8
		Go Token2_Point +Z(15 + Tokens2 * TokenHeight)
		
		Go Final +Z(25 + StackCount * TokenHeight)
	    Move Final +Z(6 + StackCount * TokenHeight)
	    Off 8
		Go Final +Z(25 + StackCount * TokenHeight)
	
	    Tokens2 = Tokens2 - 1
	    StackCount = StackCount + 1
	Fend

