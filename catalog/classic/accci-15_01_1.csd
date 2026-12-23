<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-15_01_1.csd: Pluck: Two Kinds of First Noise
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        15_01_1.ORC
; timbre:       plucked string
; synthesis:    Karplus-Strong algorithm(15)
; PLUCK with imeth = 1 (01)
; pluck-made series(f0) versus
; self-made random numbers(f77) (1)
; coded:        jpg 8/92

          instr     1    ; *****************************************************************
iamp      =         p4
ifq       =         p5   ; frequency
ibuf      =         128  ; buffer size
if1       =         0    ; f0: PLUCK produces its own random numbers
imeth     =         1    ; simple averaging

a1        pluck     iamp, ifq, ibuf, if1, imeth
          outall    a1
          endin

          instr     2    ; *****************************************************************
iamp      =         p4
ifq       =         p5   ; frequency
ibuf      =         128  ; buffer size
if1       =         77   ; f77 contains random numbers from a soundfile
imeth     =         1    ; simple averaging

a1        pluck     iamp, ifq, ibuf, if1, imeth
          outall    a1
          endin
</CsInstruments>
<CsScore>
; ACCCI: 15_01_1.SCO
; coded: jpg 8/92

; GEN functions
; "10_02_1.aiff" should exist
f 77 0 1024 1 "10_02_1.aiff" .2 0 0  ; start reading at .2 sec

; score

;          iamp    ifq
i 1 0 1 .244 220
i 1 2 . .    440

i 2 4 1 .244 220
i 2 6 . .    440

e
</CsScore>
</CsoundSynthesizer>
