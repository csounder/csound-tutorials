<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 702.csd: A More Elaborate Legato Instrument
; Richard W. Dobson. From The Csound Book, chapter 7. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     702                      ; A MORE ELABORATE LEGATO INSTRUMENT
idur      =         abs(p3)                  ; MAIN INIT BLOCK
ipch1     =         cpspch(p6)
ipch2     =         cpspch(p5)
kpch      =         ipch2
iport     =         0.1                      ; 100 MSEC PORTAMENTO
iatt      =         0.05                     ; DEFAULT DURS FOR AMPLITUDE RAMPS
idec      =         0.05                     ; ASSUME THIS IS A TIED NOTE:
iamp      =         p4                       ; SO START AT p4 LEVEL...
i1        =         -1                       ; ... AND KEEP PHASE CONTINUITY
ir        tival                              ; CONDITIONAL INIT BLOCK: TIED NOTE?
          tigoto    start
i1        =         0                        ; FIRST NOTE: RESET PHASE
iamp      =         0                        ; AND ZERO iamp
start:
iadjust   =         iatt+idec
if idur >= iadjust igoto doamp               ; ADJUST RAMP DURATIONS FOR SHORT...
iatt      =         idur/2-0.005             ; ... NOTES, 10 MSECS LIMIT
idec      =         iatt                     ; ENSURE NO ZERO-DUR SEGMENTS
iadjust   =         idur-0.01
iport     =         0.005
doamp:                                       ; MAKE AMPLITUDE RAMP (A-RATE FOR CLEANNESS)
ilen      =         idur-iadjust
amp       linseg    iamp, iatt, p4, ilen, p4, idec, p7
if ir == 0 || p6 == p5 kgoto slur            ; SKIP PITCH RAMP IF FIRST NOTE OR TIE
; MAKE PITCH RAMP, PORTAMENTO AT START OF NOTE
kpramp    linseg    ipch1, iport, ipch2, idur-iport, ipch2
kpch      =         kpramp
slur:                                        ; MAKE THE NOTE
asig      oscili    amp, kpch, 1, i1
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  1024  10 1 0.95 0.1 0.05 0.01 0.001 ; a flute-like wave

; ins  strt  dur  amp   pch   prevpch  nextamp
i 702  0     -1   0.3   7.03  7.03     np4
i 702  +     .    0.12  8.00  pp5      np4
i 702  .     .    0.66  7.06  pp5      np4
i 702  .     1    0.12  7.08  pp5      0
</CsScore>
</CsoundSynthesizer>
