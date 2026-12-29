<CsoundSynthesizer>
<CsOptions>
;-odac
</CsOptions>
<CsInstruments>

sr       = 48000
kr       = 4800
nchnls   = 2
0dbfs    = 1


;============================================================================;
;=============================== INITIALIZATION =============================;
;============================================================================;
garvb  init     0
gadel  init     0
seed            0

alwayson "start1"
alwayson "start2"
alwayson "start3"
alwayson "start4"
alwayson "start5"
alwayson "start6"
alwayson "start9"
alwayson "verb"
alwayson "del"


;============================================================================;
;================================== INSTRUMENTS =============================;
;============================================================================;
;==================================== IVORY =================================;
;============================================================================;
       
instr		start1
irate       random	1/25, 1/25
;p3          random 17.4, 17.4
kp5          random 10.050, 12.031 
kp6          random 0.005, 0.03
kp7          random 0.001, 0.09
kp8          random 17.4, 17.4
kp9          random .99, .1
		event_i		"i", 1, 0.0, 300, irate, i(kp5), i(kp6), i(kp7), i(kp8), i(kp9) 
		event_i		"i", 1, 1.0, 300, irate, i(kp5), i(kp6), i(kp7), i(kp8), i(kp9)
		event_i		"i", 1, 3.6, 300, irate, i(kp5), i(kp6), i(kp7), i(kp8), i(kp9)
		event_i		"i", 1, 6.2, 300, irate, i(kp5), i(kp6), i(kp7), i(kp8), i(kp9)

ktrig		metro		irate/1
		schedkwhennamed	ktrig, 0, 0, 1, 1/(irate), 1/(irate), irate, i(kp5), i(kp6), i(kp7), i(kp8), i(kp9)
		schedkwhennamed	ktrig, 0, 0, 1, 1/(irate), 1/(irate), irate, i(kp5), i(kp6), i(kp7), i(kp8), i(kp9)
		schedkwhennamed	ktrig, 0, 0, 1, 1/(irate), 1/(irate), irate, i(kp5), i(kp6), i(kp7), i(kp8), i(kp9)
		schedkwhennamed	ktrig, 0, 0, 1, 1/(irate), 1/(irate), irate, i(kp5), i(kp6), i(kp7), i(kp8), i(kp9)
		
ktrig		metro		irate/3
		schedkwhennamed	ktrig, 0, 0, 1, 1/(irate),   1/(irate), irate, i(kp5), i(kp6), i(kp7), i(kp8), i(kp9)
		schedkwhennamed	ktrig, 0, 0, 1, 1/(irate), 1.2/(irate), irate, i(kp5), i(kp6), i(kp7), i(kp8), i(kp9)
		schedkwhennamed	ktrig, 0, 0, 1, 1/(irate), 1.6/(irate), irate, i(kp5), i(kp6), i(kp7), i(kp8), i(kp9)
		
ktrig		metro		irate/4
		schedkwhennamed	ktrig, 0, 0, 1, 3/(irate), 3/(irate), irate, i(kp5), i(kp6), i(kp7), i(kp8), i(kp9)
		schedkwhennamed	ktrig, 0, 0, 1, 2/(irate), 2/(irate), irate, i(kp5), i(kp6), i(kp7), i(kp8), i(kp9)
endin

       instr		1
ktrig		metro		p4
		if ktrig=1 then
		reinit 		pulse
		endif
pulse:  
p3          random 12.4, 18.4
p5          random 10.050, 12.031 
p6          random 0.03, 0.01
p7          random 0.001, 0.09
p8          random 17.4, 17.4
p9          random .99, .1

print p3,p5,p6,p7,p8,p9
                                                         ; p6 = amp
ifreq  init   cpspch(p5)                                    ; p7 = vib rate
                                                         ; p8 = glis. del time (default < 1)
aglis  expseg   1, p8, 1, p3 - p8, p9                    ; p9 = freq drop factor  

k1     line     0, p3, 5
k2     oscil    k1, p7, 1
k3     linseg   0, p3 * .7, p6, p3 * .3, 0
a1     oscil    k3, (ifreq + k2) * aglis, 1

k4     linseg   0, p3 * .6, 6, p3 * .4, 0
k5     oscil    k4, p7 * .9, 1, 1.4
k6     linseg   0, p3 * .9, p6, p3 * .1, 0
a3     oscil    k6, ((ifreq + .009) + k5) * aglis, 9, .2

k7     linseg   9, p3 * .7, 1, p3 * .3, 1
k8     oscil    k7, p7 * 1.2, 1, .7
k9     linen    p6, p3 * .5, p3, p3 * .333
a5     oscil    k9, ((ifreq + .007) + k8) * aglis, 10, .3

k10    expseg   1, p3 * .99, 3.1, p3 * .01, 3.1
k11    oscil    k10, p7 * .97, 1, .6
k12    expseg   .001, p3 * .8, p6, p3 * .2, .001
a7     oscil    k12,((ifreq + .005) + k11) * aglis, 11, .5

k13    expseg   1, p3 * .4, 3, p3 * .6, .02
k14    oscil    k13, p7 * .99, 1, .4
k15    expseg   .001, p3 *.5, p6, p3 *.1, p6 *.6, p3 *.2, p6 *.97, p3 *.2, .001
a9     oscil    k15, ((ifreq + .003) + k14) * aglis, 12, .8

k16    expseg   4, p3 * .91, 1, p3 * .09, 1
k17    oscil    k16, p7 * 1.4, 1, .2
k18    expseg   .001, p3 *.6, p6, p3 *.2, p6 *.8, p3 *.1, p6 *.98, p3 *.1, .001
a11    oscil    k18, ((ifreq + .001) + k17) * aglis, 13, 1.3

       outs     a1 + a3 + a5, a7 + a9 + a11
       endin

;============================================================================;
;==================================== BLUE ==================================;
;============================================================================;

		instr	start2
irate2       random	1/64, 1/64
kp5        random 9.01, 12.03
kp6        random 0.02, 0.01                 ; p6 = amp
kp7        random 0.3, 0.97                  ; p7 = reverb send factor
kp8        random 23, 20                    ; p8 = lfo freq
kp9        random 10, 13                      ; p9 = number of harmonic   
kp10       random .2, .9                   ; p10 = sweep rate     
 
		event_i		"i", 2, 22.00, 300, irate2, i(kp5), i(kp6), i(kp7), i(kp8), i(kp9), i(kp10) 
		event_i		"i", 2, 22.13, 300, irate2, i(kp5), i(kp6), i(kp7), i(kp8), i(kp9), i(kp10) 

ktrig2		metro		irate2/6
		schedkwhennamed	ktrig2, 0, 0, 2, 4/(irate2), 6/(irate2), (irate2), i(kp5), i(kp6), i(kp7), i(kp8), i(kp9), i(kp10) 
		schedkwhennamed	ktrig2, 0, 0, 2, 4/(irate2), 6/(irate2), (irate2), i(kp5), i(kp6), i(kp7), i(kp8), i(kp9), i(kp10) 
 
ktrig2		metro		irate2/2
		schedkwhennamed	ktrig2, 0, 0, 2, 4/(irate2), 6/(irate2), (irate2), i(kp5), i(kp6), i(kp7), i(kp8), i(kp9), i(kp10) 
		schedkwhennamed	ktrig2, 0, 0, 2, 4/(irate2), 6/(irate2), (irate2), i(kp5), i(kp6), i(kp7), i(kp8), i(kp9), i(kp10) 
		
ktrig2		metro		irate2/4
		schedkwhennamed	ktrig2, 0, 0, 2, 4/(irate2), 6/(irate2), (irate2), i(kp5), i(kp6), i(kp7), i(kp8), i(kp9), i(kp10) 
		schedkwhennamed	ktrig2, 0, 0, 2, 4/(irate2), 6/(irate2), (irate2), i(kp5), i(kp6), i(kp7), i(kp8), i(kp9), i(kp10) 
endin

       instr		2
ktrig2		metro		p4
		if ktrig2=1 then
		reinit 		pulse
		endif
pulse: 

p3        random 4., 4.5
p5        random 9.01, 12.03
p6        random 0.02, 0.01                 ; p6 = amp
p7        random 0.3, 0.97                  ; p7 = reverb send factor
p8        random 23, 20                    ; p8 = lfo freq
p9        random 10, 13                      ; p9 = number of harmonic   
p10       random .2, .9                   ; p10 = sweep rate     

                                  
ifreq  =        cpspch(p5)                   
                                             
k1     random   10, 30
k2     linseg   0, p3 * .5, 1, p3 * .5, 0    
k3     linseg   .005, p3 * .71, .015, p3 * .29, .01
k4     oscil    k2, p8, 1,.2
k5     =        k4 + 2

ksweep linseg   p9, p3 * p10, 1, p3 * (p3 - (p3 * p10)), 1

kenv   expseg   .001, p3 * .01, p6, p3 * .99, .001
asig   gbuzz    kenv, ifreq + k3, k5, ksweep, k1, 15

       outs     asig, asig
garvb  =        garvb + (asig * p7)
       endin

;============================================================================;
;================================== VIOLET ==================================;
;============================================================================;

		instr	start3
irate3       random	1/10, 1/10
 
		event_i		"i", 3, 36, 300, irate3, p5, p6, p7, p8
	
ktrig3		metro		irate3
		schedkwhennamed	ktrig3, 0, 0, 2, 1/(irate3), (irate3), (irate3), p5, p6, p7, p8

ktrig3		metro		irate3
		schedkwhennamed	ktrig3, 0, 0, 2, 1/(irate3), (irate3), (irate3), p5, p6, p7, p8 

ktrig3		metro		irate3
		schedkwhennamed	ktrig3, 0, 0, 2, 1/(irate3), (irate3), (irate3), p5, p6, p7, p8

endin

       instr		3
     ktrig3		metro		p4
		if ktrig3=1 then
		reinit 		pulse
		endif
pulse:   
p3        random 7.6, 7.6
p5        random 12.087, 13.087
p6        random 0.01, 0.01         ; p6 = amp        
p7        random 0.80, 0.97          ; p7 = reverb send factor        
p8        random 57, 57             ; p8 = rand freq
ifreq  =       cpspch(p5)                    
                                             
k3     expseg  1, p3 * .5, 30 ,p3 * .5, 2
k4     expseg  10, p3 *.7, p8, p3 *.3, 6
k8     linen   p6, p3 * .333, p3, p3 * .333
k13    line    0, p3, -1

k14    randh   k3, k4, .5
a1     oscil   k8, ifreq + (p5 * .05) + k14 + k13, 1, .1

k1     expseg  1, p3 * .8, 6, p3 *.2, 1
k6     linseg  .4, p3 * .9, p8 * .96, p3 * .1, 0
k7     linseg  8, p3 * .2, 10, p3 * .76, 2

kenv2  expseg  .001, p3 * .4, p6 * .99, p3 * .6, .0001
k15    randh   k6, k7
a2     buzz    kenv2, ifreq + (p5 * .009) + k15 + k13, k1, 1, .2

kenv1  linen   p6, p3 * .25, p3, p3 * .4
k16    randh   k4 * 1.4, k7 * 2.1, .2
a3     oscil   kenv1, ifreq + (p5 * .1) + k16 + k13, 16, .3

amix   =       a1 + a2 + a3
       outs    a1 + a3, a2 + a3
garvb  =       garvb + (amix * p7)
       endin

;============================================================================;
;==================================== BLACK =================================;
;============================================================================;
    
		instr 	start4
irate4       random	1/24, 1/24
 
		event_i		"i", 4, 40, 300, irate4, p5, p6, p7, p8, p9, p10 

ktrig4		metro		irate4/1
		schedkwhennamed	ktrig4, 0, 0, 4, 1/(irate4), (irate4), (irate4), p5, p6, p7, p8, p9, p10 
		
ktrig4		metro		irate4/1
		schedkwhennamed	ktrig4, 0, 0, 4, 1/(irate4), (irate4), (irate4), p5, p6, p7, p8, p9, p10 
		 
ktrig4		metro		irate4/1
		schedkwhennamed	ktrig4, 0, 0, 4, 1/(irate4), (irate4), (irate4), p5, p6, p7, p8, p9, p10 
endin
    
       instr		4   
ktrig4		metro		p4
		if ktrig4=1 then
		reinit 		pulse
		endif
pulse: 

p3        random 1., 1.5
p5        random 13.0119, 13.045
p6        random 0.0005, 0.0005             ; p6 = amp
p7        random 2000, 7000                 ; p7 = filtersweep strtfreq
p8        random 7000, 2000                 ; p8 = filtersweep endfreq
p9        random 36, 50                     ; p9 = bandwidth 
p10       random .5, .8                     ; p10 = reverb send facto

ifreq  =       cpspch(p5)                    
                                             
k1     expon   p7, p3, p8                    
anoise rand    .23                          
a1     reson   anoise, k1, k1 / p9, 1
k2     oscil   .6, 11.3, 1, .1
k3     expseg  .001,p3 * .001, p6, p3 * .999, .001
a2     oscil   k3, ifreq + k2, 15

       outs   (a1 * .8) + a2, (a1 * .6) + (a2 * .7)
garvb  =      garvb + (a2 * p10)
       endin
       
;============================================================================;
;==================================== GREEN =================================;
;============================================================================;

		instr 	start5
irate5      random	1/50, 1/50

		event_i		"i", 5, 46, 300, irate5, p5, p6, p7, p8, p9, p10, p11, p12
		event_i		"i", 5, 49, 300, irate5, p5, p6, p7, p8, p9, p10, p11, p12

ktrig5		metro		irate5/50
		schedkwhennamed	ktrig5, 0, 0, 4, 1/(irate5)  , (irate5), (irate5), p5, p6, p7, p8, p9, p10, p11, p12
		schedkwhennamed	ktrig5, 0, 0, 4, 1.3/(irate5), (irate5), (irate5), p5, p6, p7, p8, p9, p10, p11, p12
ktrig5		metro		irate5/60
		schedkwhennamed	ktrig5, 0, 0, 4, 1/(irate5)  , (irate5), (irate5), p5, p6, p7, p8, p9, p10, p11, p12
		schedkwhennamed	ktrig5, 0, 0, 4, 1.3/(irate5), (irate5), (irate5), p5, p6, p7, p8, p9, p10, p11, p12
ktrig5		metro		irate5/70
		schedkwhennamed	ktrig5, 0, 0, 4, 1/(irate5)  , (irate5), (irate5), p5, p6, p7, p8, p9, p10, p11, p12
		schedkwhennamed	ktrig5, 0, 0, 4, 1.3/(irate5), (irate5), (irate5), p5, p6, p7, p8, p9, p10, p11, p12
endin 		
	
		instr	5                            
ktrig5		metro		p4
		if ktrig5=1 then
		reinit 		pulse
		endif
pulse: 
p3        random 0.9, 1.5
p5        random 3.049, 4.090
p6        random 0.06, 0.04                 ; p6 = amp
p7        random 0.1, 0.4                   ; p7 = reverb send factor
p8        random 1.0, 0.1                   ; p8 = pan direction
p9        random 2, 11                      ; p9 = carrier freq
p10       random 3, 11                      ; p10 = modulator freq
p11       random 12., 20.                   ; p11 = modulation index
p12       random 28., 34                    ; p12 = rand freq
                                             
ifreq   =      cpspch(p5)                    
                                             
k1     line    p9, p3, 1                     ; ... (1.0 = L -> R, 0.1 = R -> L)
k2     line    1, p3, p10                    
k4     expon   2, p3, p12                    
k5     linseg  0, p3 * .8, 8, p3 * .2, 8     
k7     randh   p11, k4                       ; p12 = rand freq
k6     oscil   k4, k5, 1, .3

kenv1  linen   p6, .03, p3, .2
a1     foscil  kenv1, ifreq + k6, k1, k2, k7, 1

kenv2  linen   p6, .1, p3, .1
a2     oscil   kenv2, ifreq * 1.001, 1

amix   =       a1 + a2
kpan   linseg  int(p8), p3 * .7, frac(p8), p3 * .3, int(p8)
       outs    amix * kpan, amix * (1 - kpan)
garvb  =       garvb + (amix * p7)
       endin
       
;============================================================================;
;================================== COPPER ==================================;
;============================================================================;
  
		instr 	start6
irate6      random	1/34, 1/34

		event_i		"i", 5, 53.3, 300, irate6, p5, p6, p7, p8, p9, p10, p11, p12

ktrig6		metro		irate6/55
		schedkwhennamed	ktrig6, 0, 0, 4, 1/(irate6), (irate6), (irate6), p5, p6, p7, p8, p9, p10, p11, p12

ktrig6		metro		irate6/89
		schedkwhennamed	ktrig6, 0, 0, 4, 1/(irate6), (irate6), (irate6), p5, p6, p7, p8, p9, p10, p11, p12
		
ktrig6		metro		irate6/144
		schedkwhennamed	ktrig6, 0, 0, 4, 1/(irate6), (irate6), (irate6), p5, p6, p7, p8, p9, p10, p11, p12
endin    	
  
        instr  6  
ktrig6		metro		p4
		if ktrig6=1 then
		reinit 		pulse
		endif
pulse: 
p3        random 7.5, 8.5
p5        random 2500, 4000                 ; p5 = FilterSweep StartFreq
p6        random 17, 40                     ; p6 = FilterSweep EndFreq
p7        random 10 , 20                    ; p7 = bandwidth
p8        random 0.6, 0.8                   ; p8 = reverb send factor
p9        random 0.05, 0.05                 ; p9 = amp
           
          
ifuncl  =      8                             
                                             
k1      phasor p4                            
k2      table  k1 * ifuncl, 19               
anoise  rand   8000
k3      expon  p5, p3, p6
a1      reson  anoise, k3 * k2, k3 / p7, 1

kenv    linen  p9, .01, p3, .05
asig    =      a1 * kenv

        outs   asig, asig
garvb   =      garvb + (asig * p8)
        endin

;============================================================================;
;==================================== SAND ==================================;
;============================================================================;

      instr 		start9
irate9       random	1/30, 1/30


		event_i		"i", 9, 60.0, 300, irate9, p5, p6, p7, p8, p9, p10 
		event_i		"i", 9, 64.2, 300, irate9, p5, p6, p7, p8, p9, p10 
		event_i		"i", 9, 69.3, 300, irate9, p5, p6, p7, p8, p9, p10 

ktrig9		metro		irate9/3
		schedkwhennamed	ktrig9, 0, 0, 9, 2.0/(irate9), (irate9), (irate9), p5, p6, p7, p8, p9, p10 
		schedkwhennamed	ktrig9, 0, 0, 9, 2.2/(irate9), (irate9), (irate9), p5, p6, p7, p8, p9, p10 

		
ktrig9		metro		irate9/3
		schedkwhennamed	ktrig9, 0, 0, 9, 3/(irate9), (irate9), (irate9), p5, p6, p7, p8, p9, p10 
		schedkwhennamed	ktrig9, 0, 0, 9, 3.1/(irate9), (irate9), (irate9), p5, p6, p7, p8, p9, p10

		 
ktrig9		metro		irate9/3
		schedkwhennamed	ktrig9, 0, 0, 9, 3.5/(irate9), (irate9), (irate9), p5, p6, p7, p8, p9, p10 
		schedkwhennamed	ktrig9, 0, 0, 9, 3.6/(irate9), (irate9), (irate9), p5, p6, p7, p8, p9, p10

endin
    
        instr 	9    
ktrig9		metro		p4
		if ktrig9=1 then
		reinit 		pulse
		endif
pulse:         

p3        random 7.9, 7.9
p5        random 4.113, 4.225               ; p5 = freq
p6        random 0.05, 0.05                 ; p6 = amp
p7        random 0.2, .43                   ; p7 = reverb send factor
p8        random 0.6, 0.6                   ; p8 = rand amp
p9        random 280, 320                   ; p9 = rand freq
p10       random .17, .52                   ; p10 = delay send factor

                                 
ifreq   =      cpspch(p5)                   
                                             
k2      randh  p8, p9, .1                    
k3      randh  p8 * .98, p9 * .91, .2        
k4      randh  p8 * 1.2, p9 * .96, .3        
k5      randh  p8 * .9, p9 * 1.3

kenv    linen  p6, p3 *.1, p3, p3 * .8

a1      oscil  kenv, ifreq + k2, 1, .2
a2      oscil  kenv * .91, (ifreq + .004) + k3, 2, .3
a3      oscil  kenv * .85, (ifreq + .006) + k4, 3, .5
a4      oscil  kenv * .95, (ifreq + .009) + k5, 4, .8

amix    =      a1 + a2 + a3 + a4

        outs   a1 + a3, a2 + a4
garvb   =      garvb + (amix * p7)
gadel   =      gadel + (amix * p10)
        endin

;============================================================================;
;==================================== SMEAR =================================;
;============================================================================;

        instr  del
asig    delay  gadel, .08
        outs   asig, asig
gadel   =      0
        endin

;============================================================================;
;==================================== SWIRL =================================;
;============================================================================;
      
       instr   verb  
       denorm garvb       
kpan   random 5, 13                   ; p4 = panrate
k1     oscil   .5, kpan, 1
k2     =       .5 + k1
k3     =       1 - k2
avrb   reverb  garvb, 2.1
       outs    avrb * k2, (avrb * k3) * (-1)
       garvb = 0
       endin

</CsInstruments>
<CsScore>


;============================================================================;
;============================================================================;
;                            == TRAPPED IN CONVERT ==                        ;
;                                Richard Boulanger                           ;
;============================================================================;
;============================================================================;
;                                     SCORE                                  ;
;============================================================================;
;================================= PARAMETERS ===============================;
;============================================================================;
; i1:  p6=amp,p7=vibrat,p8=glisdeltime (default < 1),p9=frqdrop              ;
; i2:  p6=amp,p7=rvbsnd,p8=lfofrq,p9=num of harmonics,p10=sweeprate          ;
; i3:  p6=amp,p7=rvbsnd,p8=rndfrq                                            ;
; i4:  p6=amp,p7=fltrswp:strtval,p8=fltrswp:endval,p9=bdwth,p10=rvbsnd       ;
; i5:  p6=amp,p7=rvbatn,p8=pan:1.0,p9=carfrq,p10=modfrq,p11=modndx,p12=rndfrq;
; i6:  p5=swpfrq:strt,p6=swpfrq:end,p7=bndwth,p8=rvbsnd,p9=amp               ;
; i7:  p4=amp,p5=frq,p6=strtphse,p7=endphse,p8=ctrlamp(.1-1),p9=ctrlfnc      ;
;             p10=audfnc(f2,f3,f14,p11=rvbsnd                                ;
; i8:  p4=amp,p5=swpstrt,p6=swpend,p7=bndwt,p8=rnd1:cps,p9=rnd2:cps,p10=rvbsnd;
; i9:  p4=delsnd,p5=frq,p6=amp,p7=rvbsnd,p8=rndamp,p9=rndfrq                 ;
; i10: p4=0,p5=frq,p6=amp,p7=rvbsnd,p8=rndamp,p9=rndfrq                      ;
; i11: p4=delsnd,p5=frq,p6=amp,p7=rvbsnd                                     ;
; i12: p6=amp,p7=swpstrt,p8=swppeak,p9=bndwth,p10=rvbsnd                     ;
; i13: p6=amp,p7=vibrat,p8=dropfrq                                           ;
; i98: p2=strt,p3=dur                                                        ;
; i99: p4=pancps                                                             ;
;============================================================================;
;========================= FUNCTIONS ========================================;
;============================================================================;
f1   0  8192  10   1
f2   0  512   10   10  8   0   6   0   4   0   1
f3   0  512   10   10  0   5   5   0   4   3   0   1
f4   0  2048  10   10  0   9   0   0   8   0   7   0  4  0  2  0  1
f5   0  2048  10   5   3   2   1   0
f6   0  2048  10   8   10  7   4   3   1
f7   0  2048  10   7   9   11  4   2   0   1   1
f8   0  2048  10   0   0   0   0   7   0   0   0   0  2  0  0  0  1  1
f9   0  2048  10   10  9   8   7   6   5   4   3   2  1
f10  0  2048  10   10  0   9   0   8   0   7   0   6  0  5
f11  0  2048  10   10  10  9   0   0   0   3   2   0  0  1
f12  0  2048  10   10  0   0   0   5   0   0   0   0  0  3
f13  0  2048  10   10  0   0   0   0   3   1
f14  0  512   9    1   3   0   3   1   0   9  .333   180
f15  0  8192  9    1   1   90
f16  0  2048  9    1   3   0   3   1   0   6   1   0
f17  0  9     5   .1   8   1
f18  0  17    5   .1   10  1   6  .4
f19  0  16    2    1   7   10  7   6   5   4   2   1   1  1  1  1  1  1  1
f20  0  16   -2    0   30  40  45  50  40  30  20  10  5  4  3  2  1  0  0  0
f21  0  16   -2    0   20  15  10  9   8   7   6   5   4  3  2  1  0  0
f22  0  9    -2   .001 .004 .007 .003 .002 .005 .009 .006

f 0 3600

e
</CsScore>
</CsoundSynthesizer>
<bsbPanel>
 <label>Widgets</label>
 <objectName/>
 <x>100</x>
 <y>100</y>
 <width>320</width>
 <height>240</height>
 <visible>true</visible>
 <uuid/>
 <bgcolor mode="nobackground">
  <r>255</r>
  <g>255</g>
  <b>255</b>
 </bgcolor>
</bsbPanel>
<bsbPresets>
</bsbPresets>
