<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-bass-guitar.csd: Bass Guitar from First Principles
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

gkNoteTrig init      0
gkactive  init      0                           ; Will contain number of active instances of instr 3 when legato mode is chosen. NB. notes in release stage will not be regarded as active.

          opcode    PluckedElectricString, a, iiaakaaki
iPlk, iFund, aFund, aPickup, kRefl, acutoff, abw, kInharm, iVel xin
          setksmps  1
aPlk      linseg    0, (1/iFund)*iPlk, 1, (1/iFund)*(1-iPlk), 0
aPlk      butlp     aPlk, cpsoct((iVel*7)+6)
aBuf      delayr    4
aTap1     deltapi   aPickup/aFund
aTap2     deltapi   1/aFund
; aTap2   tone     aTap2, (sr*0.5) * (1-kDamp)
          if kInharm==1 then
aTap2, aR2 hilbert   aTap2
          endif
abw       limit     acutoff * abw, 0.001, 10000 ; limit bandwidth values to prevent explosion
aTap2     butbp     aTap2, acutoff, abw         ; bandpass filter (nb. within delay buffer)

          delayw    aPlk + (aTap2 * kRefl)
          xout      aTap2 - aTap1
          endop

          instr     1                           ; read in widgets - this instrument runs constantly during performance
gkfeedback init      0.999                      ; Sustain, 0.9 to 1
gkFiltRatio init      1                         ; Filter ratio, 0.5 to 32
gkbw      init      16                          ; B width, 1 to 32
gkatt     init      0.16                        ; Attack, 0 to 3
gklegato  init      1                           ; Legato
gkLegSpeed init      0.05                       ; Legato speed, 0.01 to 1
gkVibDep  init      0.25                        ; Vibrato depth, 0 to 1
gkVibRte  init      3                           ; Vibrato rate, 0.5 to 20
gklevel   init      0.7                         ; Level, 0 to 1
gkPickupPos =         0.1                       ; Pickup position, 0.01 to 0.99
gkInharm  init      0                           ; Inharmonicity
          endin

          instr     2                           ; triggered via MIDI
gkNoteTrig init      1                          ; at the beginning of a new note set note trigger flag to '1'
icps      =         cpsmidinn(p4)               ; read in midi note pitch in cycles per second
givel     veloc     0, 1                        ; read in midi note velocity

gkcps     =         icps                        ; update a global krate variable for note pitch

          if i(gklegato)==0 then                ; if we are *not* in legato mode...
inum      =         p4                          ; read midi note number (0 - 127)
          event_i   "i", p1+1+(inum*0.001), 0, -1, icps ; call sound producing instr
krel      release                               ; release flag (1 when note is released, 0 otherwise)
          if krel==1 then                       ; when note is released...
          turnoff2  p1+1+(inum*0.001), 4, 1     ; turn off the called instrument
          endif                                 ; end of conditional
          else                                  ; otherwise... (i.e. legato mode)
iactive   =         i(gkactive)                 ; number of active notes of instr 3 (notes in release are disregarded)
          if iactive==0 then                    ; ...if no notes are active
          event_i   "i", p1+1, 0, -1, icps      ; ...start a new held note
          endif
          endif
          endin

          instr     3
kporttime linseg    0, 0.001, 1                 ; portamento time function rises quickly from zero to a held value
kporttime =         kporttime*gkLegSpeed        ; scale portamento time function with value from GUI knob widget
iPlk      =         0.1                         ; Pluck position, 0.01 to 0.99

          if i(gklegato)==1 then                ; if we are in legato mode...
krel      release                               ; sense when note has been released
gkactive  =         1-krel                      ; if note is in release, gkactive=0, otherwise =1
kcps      portk     gkcps, kporttime            ; apply portamento smooth to changes in note pitch (this will only have an effect in 'legato' mode)
acps      interp    kcps                        ; create a a-rate version of pitch (cycles per second)
kcutoff   limit     gkcps*gkFiltRatio, 20, 20000 ; cutoff frequency of the bandpass filter will be relative to the pitch of the note. Limit it to prevent out of range values that would cause filter expolosion.
kactive   active    p1-1                        ; ...check number of active midi notes (previous instrument)
          if kactive==0 then                    ; if no midi notes are active...
          turnoff                               ; ... turn this instrument off
          endif
          else                                  ; otherwise... (polyphonic / non-legato mode)
acps      =         p4                          ; pitch equal to the original note pitch
kcutoff   limit     p4*gkFiltRatio, 20, 20000   ; cutoff frequency of the bandpass filter will be relative to the pitch of the note. Limit it to prevent out of range values that would cause filter expolosion.
          endif

; In legato mode modulations are reinitialised
          if gkNoteTrig==1&&gklegato==1 then
          reinit    RESTART_ENVELOPE
          endif
RESTART_ENVELOPE:
krise     linseg    0, 0.3, 0, 1.5, 1           ; build-up envelope - modulations do not begin immediately
          rireturn
arise     interp    krise                       ; interpolation prevents discontinuities (clicks) when oscili lfos are reinitialised
avib      oscil     0.8*arise*gkVibDep, gkVibRte ; vibrato
acps      =         acps*semitone(avib)
atrm      oscil     0.8*arise*gkVibDep, gkVibRte ; tremolo

gkPickupPos portk     gkPickupPos, kporttime    ; smooth changes made to pickup position slider

ares      PluckedElectricString iPlk, p4, acps, a(gkPickupPos), gkfeedback, a(kcutoff), a(gkbw), gkInharm, givel

aenv      linsegr   0.7, 0.05, 0                ; amplitude envelope

          if i(gkatt)>0 then                    ; if attack time is anything greater than zero call the lowpass filter envelope

acfenv    expseg    p4/ (i(gkatt)*5), i(gkatt), sr/2, 1, sr/2
ares      tone      ares, acfenv
          endif

ares      =         ares*aenv*(1+atrm)*gklevel  ; scale amplitude of audio signal with envelope, tremolo and level knob widget
          outs      ares*3.3, ares*3.3
gkNoteTrig =         0                          ; reset new-note trigger (in case it was '1')
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; instrument that reads in widget data
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
