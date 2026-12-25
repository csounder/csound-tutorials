<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-pluck-cubic.csd: A String with Cubic Interpolation
; Victor Lazzarini. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; extended KS model
; using cubic interpolation
; instead of allpass filter
          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     1
; amplitude
iamp      =         p4
; frequency
ifo       =         p5
; decay rate
idec      =         p6
; pluck position
ipos      =         p7*0.5
; pickup position
; (0 is bridge, no delay between taps)
ipk       =         (1-p8)*0.5
; delay adjusted by 1/2 sample LP delay
idel      =         1/ifo - 1/(2*sr)
; decay shortening
iG        =         pow(10, -idec/(20*ifo))
iA        =         cos(3.1415927*ifo/sr)
ig        =         iG / iA

; excitation signal
; unlike line, linseg holds the last value
aexc      linseg    0, idel*ipos, iamp, idel*(0.5-ipos), 0, idel*(0.5-ipos), -iamp, ipos*idel, 0

; maximum delay T=1/20
adp       delayr    1/20
; delay feedback output
aks       deltap3   idel
; pickup forward wave
apk1      deltap3   ipk*idel
; pickup backward wave
apk2      deltap3   (1-ipk)*idel
; delay feedback with LP filter
          delayw    aexc + ig*(aks + delay1(aks))*0.5
; tidy up note envelope
asig      linenr    (apk1+apk2)*0.5, 0, 0.1, 0.01
          outall    asig
          endin

ii        =         0
          while ii <= 48 do
          schedule(1,ii/8,2,0.5,cpsmidinn(36+ii),12,0.001,0.1)
ii        +=        3
          od
          event_i("e",0,ii/8+2)
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
