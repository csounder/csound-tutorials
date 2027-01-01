; Stone
; Andrew Ikenberry
<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 32768


gaverb init 0





;sine
	instr	1

idur = p3
iamp = p4
ifrq = p5
ifun = p6
iatk = p7
irel = p8
iverbsend = p9
kenv linen iamp, iatk, idur, irel
asig oscil kenv, ifrq, ifun
outs asig, asig
gaverb = gaverb+asig*iverbsend
	endin
	




;saw
	instr 2

idur = p3
ifrq = p5
iamp = p4
ifun = p6
iatk = p7
irel = p8
ifc = p9
ifc2 = p10
iverbsend = p11
kenv linen iamp, iatk, idur, irel
kfc linseg ifc, idur/2, ifc2, idur/2, ifc
asig1 vco2 kenv, ifrq
afilt1	moogladder asig1, kfc, .2
outs afilt1, afilt1
gaverb = gaverb+afilt1*iverbsend
	endin






;FM	
	instr	3

idur = p3
ifrq = p5
iamp = p4
ifun = p6
iatk = p7
irel = p8
icar = p9
imod = p10
index = p11
ifc = p12
ifc2 = p13
iverbsend = p14
kenv linen iamp, iatk, idur, irel
kfc linseg ifc, idur/2, ifc2, idur/2, ifc
asig1 foscil kenv, ifrq, icar, imod, index, ifun
afilt1	moogladder asig1, kfc, .4
outs afilt1, afilt1
gaverb = gaverb+afilt1*iverbsend
	endin



; Granular
	instr 4

idur = p3
ifrq = p5
iamp = p4
ifun = p6
iatk = p7
irel = p8
iverbsend = p9
idensity = p10
kenv linen iamp, iatk, idur, irel
asig grain kenv, ifrq, idensity, 10, 100, .03, 1, 2, .1
outs asig, asig
gaverb = gaverb+asig*iverbsend
	endin






; Reverb
	instr 10
averbL, averbR reverbsc gaverb, gaverb, .9, 12000
outs averbL, averbR
gaverb = 0
	endin
	

</CsInstruments>
<CsScore>

;a 0 0 90

f1 0 4096 10 1

f2 0 1024 -20 1 

; Reverb
i10	0 110

;instr	strt	dur	amp	frq	fun	atk	rel	verb

i1		0	100	15000	40	1	.3	.3	.8


;instr	strt	dur	amp	frq	fun	atk	rel	fc1	fc2	verb

i2		3	30	7000	80	1	10	5	400	700	.6


i2		15	20	6000	360	1	10	5	100	500	.6
i2		15	20	6000	720	1	10	5	100	500	.6

i2		25	20	7000	80	1	10	5	400	500	.7


;instr	strt	dur	amp	frq	fun	atk	rel	car	mod	inde	fc1	fc2	verb

i3		8	15	7000	120	1	8	3	1	3	3	400	700	.3

i3		15	15	7000	360	1	3	3	1	3	3	400	600	.3


;instr	strt	dur	amp	frq	fun	atk	rel	fc1	fc2	verb

i2		33	10	3400	360	1	1	2	400	1300	.5

i2		33	10	3400	400	1	1	2	500	1300	.5

;instr	strt	dur	amp	freq	fun	atk	rel	verb	density
i4		34	10	1600	360	1	2	3	0	17

i4		34	10	1600	720	1	2	3	0	17



;instr	strt	dur	amp	frq	fun	atk	rel	fc1	fc2	verb

i2		35	30	7000	80	1	10	5	400	700	.6


;instr	strt	dur	amp	freq	fun	atk	rel	car	mod	index	fc1	fc2	verb

i3		37	30	3000	100	1	4	3	1	3	10	300	800	0


;instr	strt	dur	amp	frq	fun	atk	rel	fc1	fc2	verb

i2		51	5	2800	360	1	1	2	400	1300	.5

i2		51	5	2800	400	1	1	2	500	1300	.5



;instr	strt	dur	amp	freq	fun	atk	rel	verb	density
i4		51	5	1400	720	1	1	1	0.6	40	

i4		51	5	1400	360	1	1	1	0.6	40




;instr	strt	dur	amp	frq	fun	atk	rel	fc1	fc2	verb

i2		53	20	2000	80	1	4	5	400	1000	.6

i2		53	20	2000	100	1	3	5	400	1000	.6




;instr	strt	dur	amp	frq	fun	atk	rel	fc1	fc2	verb

i2		60	10	2000	460	1	1	2	400	1300	.5

i2		60	10	2000	500	1	1	2	500	1300	.5



;instr	strt	dur	amp	freq	fun	atk	rel	verb	density
i4		60	10	1200	460	1	3	3	0.2	16

i4		60	10	1200	820	1	3	3	0.2	16


;instr	strt	dur	amp	frq	fun	atk	rel	fc1	fc2	verb

i2		63	30	3000	80	1	10	5	400	1500	.6

i2		63	30	3000	100	1	10	5	400	1500	.7



;instr	strt	dur	amp	frq	fun	atk	rel	fc1	fc2	verb

i2		70	30	7000	80	1	10	5	400	700	.6


;instr	strt	dur	amp	frq	fun	atk	rel	fc1	fc2	verb

i2		73	10	2000	360	1	3	1	400	1500	.8

i2		73	10	2000	360	1	3	1	400	1500	.8

</CsScore>
</CsoundSynthesizer>