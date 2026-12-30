; .svg path decoder
; Leonard


kBezierStepsMax		=	20
kBezierCoefPrec		=	15
kBezierCoefOne		=	(1<<kBezierCoefPrec)

eBCmdMoveTo = 0*2
eBCmdLine = 1*2
eBCmdLineH = 2*2
eBCmdLineV = 3*2
eBCmdQuadra = 4*2
eBCmdQuadraCont = 5*2
eBCmdCubic = 6*2
eBCmdCubicCont = 7*2


; input:
; d0: bezier points
bezierInit:

			move.w	d0,m_bezierPts(a6)
			lea		m_bezierCubicCoefs(a6),a5
			lea		m_bezierQuadraCoefs(a6),a4
			move.w	d0,d7
			subq.w	#1,d7

			move.l	#kBezierCoefOne,d0
			divu.w	d7,d0					; kBezierCoefOne/(kBezierSteps-1)
			move.l	d0,a3
			moveq	#kBezierCoefPrec,d6

			moveq	#0,d0
.cLoop:		move.w	d0,d1			; t
			move.w	#kBezierCoefOne,d2
			sub.w	d0,d2			; 1-t

			move.w	d1,d3
			mulu.w	d2,d3			; (1-t)*t
			add.l	d3,d3			; 2*(1-t)*t
			lsr.l	d6,d3			; 2*(1-t)*t
			move.w	d3,2(a4)

			move.w	d2,d3
			mulu.w	d2,d3
			lsr.l	d6,d3			; (1-t)*(1-t)
			move.w	d3,(a4)
			move.w	d3,d4
			mulu.w	d2,d4			; (1-t)*(1-t)*(1-t)
			lsr.l	d6,d4
			move.w	d4,(a5)+

			mulu.w	d1,d3
			lsr.l	d6,d3			; (1-t)*(1-t)*t
			mulu.w	#3,d3			; 3*(1-t)*(1-t)*t
			move.w	d3,(a5)+

			mulu.w	d1,d1
			lsr.l	d6,d1			; t*t
			move.w	d1,4(a4)
			addq.w	#2*3,a4

			mulu.w	d1,d2
			lsr.l	d6,d2			; t*t*(1-t)
			mulu.w	#3,d2			; 3*t*t*(1-t)
			move.w	d2,(a5)+

			mulu.w	d0,d1
			lsr.l	d6,d1			; t*t*t
			move.w	d1,(a5)+

			add.l	a3,d0	; [0..$7fff]
			dbf		d7,.cLoop

			rts




bezierMove:	

			move.w	a3,d0
			beq.s	.first
			
			move.l	m_pBzVBuffer(a6),a2
			addq.w	#1,a3
			move.l	2(a2),(a5)+		; dupplicate first point
			move.w	a3,(a2)					; store vcount
			move.l	a5,m_pBzVBuffer(a6)		; backup new vbuffer pos
			clr.w	(a5)+					; keep space
			suba.l	a3,a3

.first:		move.w	(a1)+,d0
			move.w	(a1)+,d1
			rts

bezierLine:
			move.w	d0,(a5)+
			move.w	d1,(a5)+
			move.w	(a1)+,d0
			move.w	(a1)+,d1
			addq.w	#1,a3
			rts

bezierLineH:
			move.w	d0,(a5)+
			move.w	d1,(a5)+
			move.w	(a1)+,d0
			addq.w	#1,a3
			rts
bezierLineV:
			move.w	d0,(a5)+
			move.w	d1,(a5)+
			move.w	(a1)+,d1
			addq.w	#1,a3
			rts


			move.w	2(a0,a0.l),-(a1)

			move.w	(a0)+,(a0)+

bezierCubic:
			lea		m_bezierCtrlPoints(a6),a2
			move.w	d0,(a2)+
			move.w	d1,(a2)+
			move.l	(a1)+,(a2)+
			move.l	(a1)+,(a2)+
			move.l	(a1)+,(a2)+
			bra.s	bezierCubicCompute

bezierCubicCont:
			lea		m_bezierCtrlPoints(a6),a2
			move.w	d0,(a2)+
			move.w	d1,(a2)+
			move.l	m_lastCtrlPoint(a6),(a2)+
			move.l	(a1)+,(a2)+
			move.l	(a1)+,(a2)+


; d0: x0
; d1: y0
; a1: shape data
; a5: vertex buffer
; return
;  d0: end X
;  d1: end Y
bezierCubicCompute:

			; store p0
			move.w	d0,(a5)+
			move.w	d1,(a5)+

			moveq	#kBezierCoefPrec,d6
			move.w	m_bezierPts(a6),d7
			lea		-1(a3,d7.w),a3	; vcount += steps-1
			subq.w	#3,d7			; does not compute first & end point, and -1 for dbf
			lea		m_bezierCubicCoefs+4*2(a6),a4	; skip first step coefs
.vLoop:		
			lea		m_bezierCtrlPoints(a6),a2
			move.w	(a2)+,d2		; x1
			muls.w	(a4),d2			; x1*c1
			move.w	(a2)+,d3		; y1
			muls.w	(a4)+,d3		; y1*c1

		rept	3
			move.w	(a2)+,d4		; x1
			muls.w	(a4),d4			; x1*c1
			move.w	(a2)+,d5		; y1
			muls.w	(a4)+,d5		; y1*c1
			add.l	d4,d2			; 
			add.l	d5,d3			; 
		endr

			asr.l	d6,d2
			asr.l	d6,d3
			move.w	d2,(a5)+
			move.w	d3,(a5)+

			dbf		d7,.vLoop

			movem.w	-4(a2),d0-d1
			move.w	d0,d2
			add.w	d2,d2			; 2*p0
			sub.w	-8(a2),d2
			move.w	d1,d3
			add.w	d3,d3			; 2*p0
			sub.w	-6(a2),d3
			movem.w	d2-d3,m_lastCtrlPoint(a6)


			rts


bezierQuadra:
			lea		m_bezierCtrlPoints(a6),a2
			move.w	d0,(a2)+
			move.w	d1,(a2)+
			move.l	(a1)+,(a2)+
			move.l	(a1)+,(a2)+
			bra.s	bezierQuadraCompute

bezierQuadraCont:
			lea		m_bezierCtrlPoints(a6),a2
			move.w	d0,(a2)+
			move.w	d1,(a2)+
			move.l	m_lastCtrlPoint(a6),(a2)+
			move.l	(a1)+,(a2)+

; d0: x0
; d1: y0
; a1: shape data
; a5: vertex buffer
; return
;	d0: end X
;	d1: end Y
;	a1: shape data
bezierQuadraCompute:

			; store p0
			move.w	d0,(a5)+
			move.w	d1,(a5)+

			moveq	#kBezierCoefPrec,d6
			move.w	m_bezierPts(a6),d7
			lea		-1(a3,d7.w),a3	; vcount += steps-1
			subq.w	#3,d7			; does not compute first & end point, and -1 for dbf
			lea		m_bezierQuadraCoefs+3*2(a6),a4	; skip first step coefs

.vLoop:		
			lea		m_bezierCtrlPoints(a6),a2
			move.w	(a2)+,d2		; x1
			muls.w	(a4),d2			; x1*c1
			move.w	(a2)+,d3		; y1
			muls.w	(a4)+,d3		; y1*c1

		rept	2
			move.w	(a2)+,d4		; x1
			muls.w	(a4),d4			; x1*c1
			move.w	(a2)+,d5		; y1
			muls.w	(a4)+,d5		; y1*c1
			add.l	d4,d2			; 
			add.l	d5,d3			; 
		endr

			asr.l	d6,d2
			asr.l	d6,d3
			move.w	d2,(a5)+
			move.w	d3,(a5)+

			dbf		d7,.vLoop
			movem.w	-4(a2),d0-d1
			move.w	d0,d2
			add.w	d2,d2			; 2*p0
			sub.w	-8(a2),d2
			move.w	d1,d3
			add.w	d3,d3			; 2*p0
			sub.w	-6(a2),d3
			movem.w	d2-d3,m_lastCtrlPoint(a6)
			rts

; a0: shape cmd
; a1: shape data
bezierShapeBuild:
		IF ASSERT
			move.l	#$700,d7
			tst.w	m_bezierPts(a6)
			beq		Assert
		ENDC

			lea		m_vertexBuffer(a6),a5
.shapeLoop:
			move.l	a5,m_pBzVBuffer(a6)
			clr.w	(a5)+
			suba.l	a3,a3			; vcount=0
.cmdLoop:
			moveq	#0,d7
			move.b	(a0)+,d7		; cmd
			bmi		.ends

			lea		bezierMove(pc),a2
			add.w	.jmpTable(pc,d7.w),a2
			jsr		(a2)
			bra.s	.cmdLoop

.ends:		move.l	m_pBzVBuffer(a6),a2
			addq.w	#1,a3
			move.l	2(a2),(a5)+		; dupplicate first point
			move.w	a3,(a2)			; store last vcount
			clr.w	(a5)+			; store very last vcount at 0 ( end marker )

		IF ASSERT
			lea		m_vertexBuffer(a6),a0
			sub.l	a0,a5
			move.l	#$f80,d7
			cmpa.l	#kVertexBufferSize,a5
			bgt		Assert
		ENDC

			rts

.jmpTable:	dc.w	bezierMove-bezierMove
			dc.w	bezierLine-bezierMove
			dc.w	bezierLineH-bezierMove
			dc.w	bezierLineV-bezierMove
			dc.w	bezierQuadra-bezierMove
			dc.w	bezierQuadraCont-bezierMove
			dc.w	bezierCubic-bezierMove
			dc.w	bezierCubicCont-bezierMove
