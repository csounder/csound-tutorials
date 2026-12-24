<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-shimmer.csd: Shimmer Reverb
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    PitchShifter, a, akkki
          setksmps  1                           ; kr=sr
asig, kpitch, kfdb, kdel, iwin xin
kdelrate  =         (kpitch-1)/kdel
avdel     phasor    -kdelrate                   ; 1 to 0
avdel2    phasor    -kdelrate, 0.5              ; 1/2 buffer offset
afade     tablei    avdel, iwin, 1, 0, 1        ; crossfade windows
afade2    tablei    avdel2, iwin, 1, 0, 1
adump     delayr    1
atap1     deltapi   avdel*kdel                  ; variable delay taps
atap2     deltapi   avdel2*kdel
amix      =         atap1*afade + atap2*afade2  ; fade in/out the delay taps
          delayw    asig+amix*kfdb              ; in+feedback signals
          xout      amix
          endop

          opcode    m_reverb, aa, aakkkkkki
ainl, ainr, klevel, kfbk, kdamp, kshimmer, kfreeze_trigger, kfreeze_off, iwin xin

; Limit some parameters to secure ranges and setup some basics
kfreeze_time init      0
kfbk      limit     kfbk, 0, .9
kshimmer  limit     kshimmer, 0, (.9 - kfbk * .5555)
          denorm    ainl, ainr

apitchl   init      0
apitchr   init      0
arevl, arevr reverbsc  (ainl*klevel+apitchl*kshimmer*.2), (ainr*klevel+apitchr*kshimmer*.2), kfbk, kdamp
apitchl   PitchShifter arevl, 2, (kshimmer*.5), .1, iwin
apitchr   PitchShifter arevr, 2, (kshimmer*.5), .1, iwin

; Freezing
; Fade in and out, when conditions are right
          if (kfreeze_trigger >0) then
kfreeze_time =         1
          endif
kfreeze_trigger port      kfreeze_trigger, .02

          if (kfreeze_off == 1) then
kfreeze_time =         kfbk
kfreeze_time port      kfreeze_time, .5
          endif

; Set the input signal
afinl     =         arevl * kfreeze_trigger
afinr     =         arevr * kfreeze_trigger
afreezel, afreezer reverbsc  afinl, afinr, kfreeze_time, kdamp

aoutl     =         (arevl+afreezel*.5) + apitchl *.5
aoutr     =         (arevr+afreezer*.5) + apitchr *.5
          xout      aoutl, aoutr
          endop

          instr     1
klvl      init      .3
kenv      expseg    .00001, .0001, 1, .75, .00001
a1        oscil     kenv, 330, 1
kft       linseg    0, .01, 1, .6, 1, .01, 0, p3-.62, 0
kfo       linseg    0, p3-.7, 0, .1, 1, .1, 0, .1, 0
klevel    linseg    1, .1, 1, .001, 0, .1, 0, .001, 1, p3-.202, 1
aol, aor  m_reverb  a1, a1, klevel, .9, 12000, .9, p4*kft, kfo, 2
          outs      ((a1+aol*klvl))*.86, ((a1+aor*klvl))*.86
          endin
</CsInstruments>
<CsScore>
f 1 0 32768 10 1
f 2 0 16384 20 2 1

i 1 0 5  0
i 1 5 15 1
e
</CsScore>
</CsoundSynthesizer>
