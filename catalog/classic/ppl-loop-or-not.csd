<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ppl-loop-or-not.csd: Mincer, Loop or Not
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gSnd      =         "fox.wav"
giftsnd   ftgen     0, 0, 0, 1, gSnd, 0, 0, 1

          instr     1
; receive the widget values
kloopstart init      0.4                   ; loopstart, 0 to 1e+12
kloopend  init      1.5                    ; loopend, 0 to 1e+12
kloop     init      0                      ; loop

; setting general values
isndlen   filelen   gSnd
ksound    init      1                      ; start with sound
kndxrelprv init      -1                    ; value of kndxrel in the previous k-cycle
kend      init      0                      ; 1 if no loop and end has been reached
kstart01  =         kloopstart/isndlen     ; start in 0-1 range
kend01    =         kloopend/isndlen       ; end in 0-1 range
ifqbas    =         1 / isndlen            ; phasor frequency for the whole file
; set kloopend to isndlen if 0 or larger than isndlen
kloopend  =         (kloopend == 0 || kloopend > isndlen ? isndlen : kloopend)

; calculate time pointer for mincer
kfqrel    =         ifqbas / (kend01-kstart01) ; phasor frequency for the selected section
kfac      =         (kloopend-kloopstart)  ; factor because of relative length
kstrt     =         kloopstart
andxrel   phasor    kfqrel

; make "sound" or "no sound" depending on the loop button
kndxrel   max_k     andxrel, 1, 1          ; maximum of andxrel in this k-cycle
; if loop selected, make contiuous sound
          if kloop == 1 then
ksound    =         1
kend      =         0
; if no loop selected ...
          else
; ...make sound if end of file has not been reached ...
          if kndxrel > kndxrelprv && kend == 0 then
ksound    =         1
; ...otherwise stop sound and tell that the end has been reached
          else
ksound    =         0
kend      =         1
          endif
          endif

; calculate audio and output result
          if ksound == 1 && kend == 0 then
atimpt    =         andxrel * kfac + kstrt
asnd      mincer    atimpt, 1, 1, giftsnd, 1
          else
asnd      =         0
          endif
          outall    asnd

; set kndxrel as kndxrelprv in the next k-cycle
kndxrelprv =         kndxrel

          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
