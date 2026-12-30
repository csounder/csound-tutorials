<CsoundSynthesizer>
<CsOptions>
-dm0
</CsOptions>
<CsInstruments>

0dbfs = 32767	;standardize amplitudes
nchnls = 2

seed 0 ;derive seed for random numbers from system clock
#include "lowprimestables_03a.txt" ;read all composition f-tables from text file
gaout	init	0	;final sound


instr 1	;fires up an instrument that runs for the entire time of the composition
	ktrig init 1
	if(ktrig == 1) then
		event "i", 5, 0, gitime	;p3 here determines the length of the composition
		event "i", 1000, 0, gitime	;start instrument for post-processing and output
		ktrig = 0
	endif
endin

instr 5	;counts the time and fires up an instrument each onset-time
;runs for the entire time of the composition.
;identify the numbers assigned to each f-table
print p3
#include "lpc01A5.txt"
print gimaster	;display number assigned to master waveform
print gimasterINV	;display number assigned to master waveform
print gimasterRETR	;display number assigned to master waveform
print gimasterCANCR	;display number assigned to master waveform

	gknextOnset		init	0					;ensure first note plays at time = 0
	gkgentime		init	0					;initialize time to 0
	if(gkonsethz<=0) then
		gkonsethz = 0.001
	endif
	gkonset		=		1/gkonsethz			;convert onset hz to onset seconds
;printk 2, gkonsethz
;printk 2, gkdur, 8
;printk 2, gkhz, 15
;counts time in krate time intervals. 1/kr is in units of seconds, 
; so gkclock is in seconds.
	gkclock init 0
	gkclock = gkclock + 1/kr	;this is executed once each k-cycle
;fires one or more notes when it's time to do so
	if(gkclock >= gkgentime) then
		;fire up instr 50, which in turn plays one or more notes
		event "i", 50, 0, 0.1, gkdur, gkhz, gkthick
		;event "i", 50, 0, 0.1, gkdur, gkhz2, gkthick
		gkgentime = gkgentime + gkonset ;compute time for next onset
	endif
endin

;fires multiple notes
;p3 duration of this instrument (not important, it 
; executes only at init time)
;p4 duration of notes to be fired
;p5 pitch (or central pitch) of notes to be fired
;p6 number of notes to be fired (should be an integer, could be zero)
instr 50	;fires up multiple notes at onset-time
	ktrig		init		0
	if(ktrig == 0) then
		khzcenter	init		p5
		kthickness	init		p6
		loop:
;prints "\n at startloop\n"
;printk 10,gkclock
			khzlimit	init		750	;hz at which lower note starts to get louder
			if(kthickness <= 0)  kgoto endloop
			khz1		random	khzcenter*(1-gkhzspread), khzcenter*(1+ gkhzspread)
			khz2		random	khzcenter*(1-gkhzspread), khzcenter*(1+ gkhzspread)
			;if hz greater than hzlimit, make 2nd note much lower
			if(khz1> khzlimit) then
				khz2 = khz2/5
			endif
			kamp1		=		gkamp/(p6)
			;printk 0.01, kamp1, 10
			kamp2		=		kamp1
			;if hz greater than hzlimit, make 2nd note increasingly louder
			if(khz1> khzlimit) then
				kamp2 = kamp1 * ( (khz1-khzlimit)/khzlimit )
			endif
			konset	random	0, gkonsetspread*gkonset
			kdurmax	=		p4 * (1+gkdurspread)
			kdurmin	=		p4 * (1-gkdurspread)
			if (kdurmin < 0) then
				kdurmin = 0
			endif
			kdur		random	kdurmin, kdurmax
			event "i", 100, konset, kdur, khz1, kamp1, \
						  gkamplfoperiod, gkrisefract, gkdecayfract, gimaster
			kthickness = kthickness - 1
;prints "\n at endloop\n"
			kgoto loop
		endloop:
		ktrig = 1
	endif
endin

;plays one note
;p3 duration
;p4 hz (pitch)
;p5 amplitude
;p6 period of lfo to be applied to amplitude
;p7 amplitude envelope rise fraction
;p8 amplitude envelope decay fraction
;p9 table number for waveform
instr 100	;plays a single note
;print p3
;print p4
;print p5
;print p6
;print p7
;print p8
;print p9
;prints "\n note \n"
;printk 0.5, gkclock
	kenv		linen	1, p3*p7, p3, p3*p8
	if(giuseamplfo==1) then
		kamplfo1	lfo		1, p6
		kamplfo	=		1-kamplfo1
		ares		oscil	kamplfo * kenv * p5, p4, p9
	endif
	if(giuseamplfo!=1) then
		ares		oscil kenv*p5, p4, p9
	endif
	gaout =	gaout + ares
endin

instr 1000	;final processing of sound, and output
	if(giuseglobalamplfo == 1) then
		kglobalLFOamp	oscili	1, gkglobalLFOhz, gimaster
		kamp			=		gkamp * 0dbfs * (1-(kglobalLFOamp * gkglobalLFOamt))
	endif
	if(giuseglobalamplfo == 0) then
		kamp			=		gkamp * 0dbfs
	endif
	gaout	=	gaout * kamp * gkglobalrisedecay	;apply global LFO
	outall gaout
	gaout = 0
endin
</CsInstruments>
<CsScore>
;f1 0 131073 		9 1 1 0					;single sine tone

;run instrument 1 long enough to turn it on
i1 0 1 
</CsScore>

</CsoundSynthesizer>
<bsbPanel>
 <label>Widgets</label>
 <objectName/>
 <x>245</x>
 <y>45</y>
 <width>972</width>
 <height>994</height>
 <visible>true</visible>
 <uuid/>
 <bgcolor mode="background">
  <r>234</r>
  <g>255</g>
  <b>246</b>
 </bgcolor>
</bsbPanel>
<bsbPresets>
</bsbPresets>
