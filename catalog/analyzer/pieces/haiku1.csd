<!-- Haiku I, by Iain McCurdy -->
<CsoundSynthesizer>
<CsOptions>
-dm16
</CsOptions>
<CsInstruments>

ksmps 		= 		32
nchnls 		= 		2
0dbfs 		= 		0.8016

gisine		ftgen		0, 0, 4096, 10, 1
gasendL		init		0
gasendR		init		0
		seed		0
		alwayson	"start_6_long_notes"
		alwayson	"reverb"

		instr		start_6_long_notes
		event_i		"i", "trombone", 0, 3600
		event_i		"i", "trombone", 1, 3600
		event_i		"i", "trombone", 2, 3600
		event_i		"i", "trombone", 3, 3600
		event_i		"i", "trombone", 4, 3600
		event_i		"i", "trombone", 5, 3600
		endin

		instr		trombone
knote		init		rnd(12)+54
knote		=		int(knote)
ktrig		metro		0.015
		if ktrig=1 then
		reinit 		retrig
		endif
retrig:
inote1		init		i(knote)
inote2		init		rnd(12)+54
inote2		=		int(inote2)
inotemid	=		inote1+((inote2-inote1)/2)
idur		=		22.5+rnd(5)
icurve		=		2
		timout		0, idur, skip
knote		transeg		inote1,idur/2,icurve,inotemid,idur/2,-icurve,inote2	
skip:
		rireturn
kenv		linseg		0, 25, 0.03, p3-50, 0.03, 25, 0
kdtn		jspline		0.05, 0.4, 0.8	
knh		init		75
klh		init		1
kmul		rspline		0.3, 0.82, 0.04, 0.2
kamp		rspline		0.02, 3, 0.05, 0.1
a1		gbuzz		kenv*kamp, cpsmidinn(knote)*semitone(kdtn), 75, 1, kmul^1.75, gisine
a1		dcblock2	a1
kpan		rspline		0,1,0.1,1
a1, a2		pan2		a1, kpan
		outs		a1, a2
gasendL		=		gasendL+a1
gasendR		=		gasendR+a2
		endin

		instr		reverb
aL, aR		reverbsc	gasendL,gasendR,0.85,10000
		outs		aL, aR
		clear		gasendL, gasendR
		endin
		
</CsInstruments>

<CsScore>
f 0 3600
e
</CsScore>

</CsoundSynthesizer>
