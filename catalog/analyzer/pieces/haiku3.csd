<!-- Haiku III, by Iain McCurdy -->
<CsoundSynthesizer>
<CsOptions>
-dm16
</CsOptions>
<CsInstruments>
                                                
ksmps 		= 		32
nchnls 		= 		2             
0dbfs		=		0.7113

gisine		ftgen		0,0,4096,10,1
gasendL		init		0	
gasendR		init		0	                       
gamixL		init		0
gamixR		init		0
seed		0
gitims		ftgen		0, 0, 128, -7, 1, 100, 0.1
		alwayson	"start_sequences"
		alwayson	"spatialise"
		alwayson	"reverb"
	
		instr		start_sequences
gamixL		init		0
gamixR		init		0
krate		rspline		0.3, 6, 0.1, 0.8
ktrig		metro		krate
koct		rspline		4.3, 9.5, 0.1, 1
kcps		=		cpsoct(koct)
kpan		rspline		0, 1, 0.1, 1
kamp		rspline		0.1, 1, 0.25, 2
kwgoct1		rspline		6, 9, 0.05, 1
kwgoct2		rspline		6, 9, 0.05, 1
		schedkwhennamed	ktrig, 0, 0, "wguide2_note", 0, 4, kcps, kwgoct1, kwgoct2, kamp, kpan;, krate
		endin

		instr		wguide2_note
aptr		line		0, 1/p4, 1
awavlet		tablei		aptr, gisine, 1
awavlet		=		awavlet*(p7^3)
ioct1		random		5, 11
ioct2		random		5, 11
aplk1		transeg		1+rnd(0.2), 0.1, -15, 1
aplk2		transeg		1+rnd(0.2), 0.1, -15, 1
idmptim		random		0.1, 3
kcutoff		expseg		20000, p3-idmptim, 20000, idmptim, 200, 1, 200
awg2		wguide2 	awavlet, cpsoct(p5)*aplk1, cpsoct(p6)*aplk2, kcutoff, kcutoff, 0.27, 0.23
awg2		dcblock2	awg2
arel		linseg		1, p3-idmptim, 1, idmptim, 0
awg2		=		awg2*arel
ktim		timeinsts
		if ktim>0.01 then
krms		rms	awg2
		if krms<0.001 then
		turnoff
		endif
		endif
awg2		=		awg2/(rnd(4)+3)
gasendL		=		gasendL+awg2/10
gasendR		=		gasendR+awg2/10
aL,aR		pan2		awg2, p8
gamixL		=		gamixL+aL
gamixR		=		gamixR+aR
		endin

		instr		spatialise
adlytim1	rspline		1, 20, 0.1, 0.4
adlytim2	rspline		1, 20, 0.1, 0.4
aL		vdelay		gamixL, adlytim1+50, 100
aR		vdelay		gamixR, adlytim2+50, 100
		outs		aL, aR
gasendL		=		gasendL+aL/5
gasendR		=		gasendR+aR/5
		clear		gamixL, gamixR
endin

		instr		reverb
aL, aR		freeverb	gasendL, gasendR, 0.6, 0.9
		outs		aL, aR
		clear		gasendL, gasendR
		endin

</CsInstruments>

<CsScore>
f 0 3600
e
</CsScore>


</CsoundSynthesizer>
