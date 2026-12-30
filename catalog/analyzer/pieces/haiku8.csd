<!-- Haiku VIII, by Iain McCurdy -->
<CsoundSynthesizer>
<CsOptions>
-dm16
</CsOptions>
<CsInstruments>

ksmps 	= 		32
nchnls = 		2
0dbfs 	= 		0.7623

gidurs		ftgen		0, 0, -100, -17, 0,4, 5,1, 45,1/2, 70,1/4, 90,1/3
gilens		ftgen		0, 0, -100, -17, 0,0.4, 85,4
giwave		ftgen		0, 0, 4096, 10, 1, 0, 0, 0, 0.05
gisine		ftgen		0, 0, 4096, 10, 1
gasendL		init		0
gasendR		init		0
		seed		0
		alwayson	"start_3_sequences"
		alwayson	"reverb"

		instr		start_3_sequences
		event_i		"i", "sequence", 0, 60*5
		event_i		"i", "sequence", 0, 60*5
		event_i		"i", "sequence", 0, 60*5
		turnoff
		endin

		instr		sequence
kndx		randomh		0,1, 1
krate		table		kndx, gidurs, 1
ktrig		metro		2/krate
knote		randomh		0, 12, 0.1
kamp		rspline		0, 0.1, 1, 2
kpan		rspline		0.1, 0.9, 0.1, 1
kmul		rspline		0.1, 0.9, 0.1, 0.3
		schedkwhen	ktrig, 0, 0, "note", rnd(0.1), 0.01, int(knote)*3, kamp, kpan, kmul
		endin

		instr		note
iratio		=		int(rnd(20))+1
p3		table		rnd(1), gilens, 1
aenv		expseg		1, p3, 0.001
aperc		expseg		5, 0.001, 1, 1, 1
iprob		random		0, 1
		if iprob<=0.1 then
irange		random		-8, 4
icurve		random		-4, 4
abend		transeg		1, p3, 0, semitone(irange)
aperc		=		aperc*abend
		endif
kmul		expon		abs(p7), p3, 0.0001
a1 		gbuzz 		p5*aenv, cpsmidinn(p4)*iratio*aperc, int(rnd(500)), rnd(12)+1, kmul, giwave
iprob2		random		0,1
		if iprob2<=0.2&&p3>1 then
kfshift 	transeg 	0, p3, -15, rnd(200)-100
ar,ai		hilbert  	a1
asin		oscili		1, kfshift, gisine, 0
acos		oscili   	1, kfshift, gisine, 0.25
amod1		=		ar*acos
amod2		= 		ai*asin
a1		= 		((amod1-amod2)/3)+a1
		endif
a1		butlp		a1, cpsoct(rnd(8)+4)
a1,a2		pan2		a1, p6
a1		delay		a1, rnd(0.03)+0.001
a2		delay		a2, rnd(0.03)+0.001
		outs		a1, a2
gasendL		=		gasendL+a1*0.3
gasendR		=		gasendR+a2*0.3
		endin

		instr		reverb
aL,aR		reverbsc	gasendL, gasendR, 0.75, 10000
		outs		aL, aR
		clear		gasendL, gasendR
		endin

</CsInstruments>

<CsScore>
f 0 3600
e
</CsScore>


</CsoundSynthesizer>
