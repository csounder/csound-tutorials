<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-dobson-portamento.csd: Legato and Portamento
; Richard Dobson. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Richard Dobson
; portamento.orc
; p7 is the amp of the next note, for us to ramp towards
; p8 is amp of previous note, to ramp from.
; p9 is the peak amp (expression)

          instr     1
idur      =         abs(p3)
kpch      =         p5
ipramp    =         0.1
i1        =         -1                        ; phase for tied note
iamp      =         p4                        ; tied note starts at score amp
ir        tival
          tigoto    start
i1        =         0                         ; first note, reset phase
iamp      =         0                         ; set start amp
start:
; base amplitude ramp from previous note to next note
amp       linseg    iamp, 0.05, p4, idur-0.1, p4, 0.05, p7
; skip pitch ramp generation if not needed
          if ir==0 || p6==p5 kgoto slur
kpchramp  linseg    p6, ipramp, p5, idur-ipramp, p5
kpch      =         kpchramp
slur:
aslur     linseg    0, idur/2, p8, idur/2, 0  ; expression envelope
aamp      =         amp + aslur
asig      oscili    aamp, kpch, 1, i1
          outall    asig/32768
          endin
</CsInstruments>
<CsScore>
; portamento.sco

f 1 0 1024 10 1
; p8 sets size of expression swell (additive),
; p4 sets base amp for note
; use + notation to ensure notes connect cleanly as monophonic
; 1      2     3       4     5     6     7         8
; No. start dur base-amp pch ppch nextamp expramp
i 1   0     -1  5000     333 333  np4     10000
i 1   +     -2  2000     523 pp5  np4     3000
i 1   +     -1  11000    417 pp5  np4     4000
i 1   +     2   2000     465 pp5  0       10000
; second legato voice at the octave, using fractional i1 notation
i 1.1 0 -1 5000  666  333 np4 10000
i 1.1 + -2 2000  1046 pp5 np4 3000
i 1.1 + -1 11000 834  pp5 np4 4000
i 1.1 + 2  2000  930  pp5 0   10000
e
</CsScore>
</CsoundSynthesizer>
