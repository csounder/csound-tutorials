<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-basic4.csd: Slur with Levels
; Richard Dobson. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; basic4.orc
; here p7 is the amp of the NEXT note, for us to ramp towards
; and p8 is amp of previous note, to ramp from.
; NB how CSound processes these: the final npX, and first ppX vals will be zero
; p9 is the peak amp (expression)

          instr     1
idur      =         abs(p3)
kpch      =         p5
ipramp    =         0.01
i1        =         -1                        ; PHASE FOR TIED NOTE
iamp      =         p4                        ; TIED NOTE STARTS AT SCORE AMP
iendamp   =         p7                        ; AND RAMPS TO NEXT NOTE
ir        tival
          tigoto    start
i1        =         0                         ; FIRST NOTE, RESET PHASE
iamp      =         0                         ; SET START AMP
iendamp   =         0                         ; AND END AMP TO ZERO
start:
; BASE AMPLITUDE RAMP FROM PREVIOUS NOTE TO NEXT NOTE
kamp      linseg    iamp, 0.02, p4, idur-0.1, p4, 0.08, iendamp

; SKIP PITCH RAMP GENERATION IF NOT NEEDED
          if ir==0 || p6==p5 kgoto slur1
kpchramp  linseg    p6, ipramp, p5, idur-ipramp, p5
kpch      =         kpchramp

slur1:
; p9 SETS PEAK OF EXPRESSION POINT
kslur     linseg    0, idur/2, p9, idur/2, 0  ; EXPRESSION ENVELOPE
kamp      =         kamp + kslur
; aamp =  amp + aslur   ; CLEAN THIS WAY, NO ZIPPER NOISE
tone:
asig      oscili    kamp, kpch, 1, i1
; asig oscili aamp,kpch,1,i1
          outall    asig
          endin
</CsInstruments>
<CsScore>
; there is still something not quite right about this sound:
; if you listen very carefully to the initial attack and the first slur point,
; you can hear a slight buzzing noise. You can remove this by lengthening the
; attack and decay time of the main envelope.
; however, we dont want slow attacks all the time! What is going on?
; In fact, the problem arises from the use of a slower control rate to update
; the envelope values. It's fine for most things, but for fast attacks it is
; still too coarse. By changing LINSEG to update on every sample (ie
; by makeing it an audio-rate generator) we can eliminate the problem.

; Expression control:
; in this instrument the expression is confined to a simple swell
; (or its inverse). It is clearly possible to define more segments in the
; linseg generator, either receiving parameters from the score, or selected
; en bloc by a number.
; However, a more flexible solution arises directly from the tie mechanism
; it is possible to define a single note as made up of several 'sub-notes'
; at the one pitch, each given its expression level. Notes of arbitrary
; expressive complexity can be created this way, the only precaution being
; the need, in the instrument definition, to ensure that line segment durations
; do not exceed the overall duration (for a given sub-note).

; basic4.sco
; add third slurred note, and try varied amps too

f 1 0 1024 10 1
; neg p3 for a held note, NB: MUST use abs(p3) in orc!
i 1 0 -4 .61 333 pp5  ; held note, but p3 still controls envelope
; the slurred note: amp is what the main note will have got to,
i 1 2 -2 .305 523 pp5  ; special env for this
i 1 3 1  .229 415 pp5
e
</CsScore>
</CsoundSynthesizer>
