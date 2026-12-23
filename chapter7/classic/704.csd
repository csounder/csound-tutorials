<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 704.csd: Legato with Swells and Vibrato
; Richard W. Dobson. From The Csound Book, chapter 7. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     704                      ; LEGATO WITH SWELLS AND VIBRATO
idur      =         abs(p3)                  ; MAIN INIT BLOCK
idovib    =         1
i2        =         -1                       ; VIBRATO PHASE
irise     =         idur*p9                  ; p9 PROPORTIONAL, 0 < p9 < 1
ifall     =         idur-irise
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
i2        =         0.25                     ; VIB STARTS WITH COSINE PHASE
iamp      =         0                        ; AND ZERO iamp
start:
iadjust   =         iatt+idec
if idur >= iadjust igoto doamp               ; ADJUST RAMP DURATIONS FOR SHORT...
iatt      =         idur/2-0.005             ; ... NOTES, 10 MSECS LIMIT
idec      =         iatt                     ; ENSURE NO ZERO-DUR SEGMENTS
iadjust   =         idur-0.01
iport     =         0.005
idovib    =         0
doamp:                                       ; MAKE AMPLITUDE RAMP (A-RATE FOR CLEANNESS)
ilen      =         idur-iadjust
amp       linseg    iamp, iatt, p4, ilen, p4, idec, p7
if ir == 0 || p6 == p5 kgoto slur            ; SKIP PITCH RAMP IF FIRST NOTE OR TIE
; MAKE PITCH RAMP, PORTAMENTO AT START OF NOTE
kpramp    linseg    ipch1, iport, ipch2, idur-iport, ipch2
kpch      =         kpramp
slur:                                        ; MAKE THE NOTE
aslur     linseg    0, irise, p8, ifall, 0   ; p8 = AMPLITUDE OF SWELL
if idovib == 0 goto slur1                    ; SKIP VIBRATO IF SHORT NOTE
avib      oscili    0.5, 4.5, 2, i2          ; MED SPEED, ASSUME SINE FOR f2
avib      =         avib+0.5                 ; OFFSET SO RANGE = 0...1
aslur     =         aslur*avib               ; APPLY VIBRATO TO SWELL
slur1:
aamp      =         amp+aslur
asig      oscili    aamp, kpch, 1, i1
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  1024  10 1 0.95 0.1 0.05 0.01 0.001 ; a flute-like wave
f2   0  4096  10 1                          ; the vibrato, a sine

; ins  strt  dur    amp   pch   prevpch  nextamp  swell  peak
i 704  0     1      0.3   8.04  8.04     0        0.45   0.5
i 704  +     0.7    0.3   9.00  9.00     0        -0.21  0.4
i 704  +     -0.09  0.24  8.11  8.11     np4      0.15   0.05
i 704  +     -0.09  0.36  8.10  pp5      np4      0.21
i 704  +     0.09   0.45  8.09  pp5      0        0.27
i 704  +     -1     0.6   8.07  8.07     np4      0.3    0.6
i 704  +     1      0.3   8.06  pp5      0        0.15   0.2
</CsScore>
</CsoundSynthesizer>
