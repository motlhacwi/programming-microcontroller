	#include <p16f627a.inc>
	__config h'3D10'

start	movlw	.7		
		movwf	cmcon	
		bsf		status,5 
		bcf		trisa,0		
		bcf		trisa,1		
		bcf		trisa,2
		bcf		trisa,3
		bcf		trisb,0
		bcf		trisb,1
		bcf		trisb,2
		bcf		trisb,3
		bsf		trisb,4
		bcf		status,5		

SWITCH	BTFSS	portb,4
		goto	STOP
		goto	Blink

STOP	bcf		PORTA,0
		bcf		PORTA,1
		bcf		PORTA,2
		bcf		PORTA,3
		bcf		PORTB,0
		bcf		PORTB,1
		bcf		PORTB,2
		bcf		PORTB,3
		goto	SWITCH

Blink	bsf		porta,0		
		bsf		PORTA,1
		bsf		PORTA,2
		bsf		PORTA,3
		call 	Delay
		bcf		PORTA,0
		bcf		PORTA,1
		bcf		PORTA,2
		bcf		PORTA,3
		call	Delay
		bsf		portb,0		
		bsf		PORTB,1
		bsf		PORTB,2
		bsf		PORTB,3
		call	Delay
		bcf		PORTb,1
		bcf		PORTB,0
		bcf		PORTB,1
		bcf		PORTB,2
		bcf		PORTB,3
		call	Delay
		goto	SWITCH
		goto	Blink
		
	

Delay 		movlw 		.50
			movwf 		40h
Loop3 		movlw 		.200
			movwf 		35h
Loop2		movlw 		.32
			movwf 		60h
Loop1		decfsz		60h,1
			goto 		loop1
			decfsz 		35h,1
			goto 		loop2
			decfsz 		40h,1
			goto 		loop3
			return
			end