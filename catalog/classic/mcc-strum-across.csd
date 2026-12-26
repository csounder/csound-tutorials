<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-strum-across.csd: Strum Across the Strings
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     0, 0, 4096, 10, 1          ; sine wave
gaRvbSendL, gaRvbSendR init      0             ; initialise reverb stereo send global audio signal
gkactive  init      0                          ; Number of active notes

          instr     1
kx        rspline   .1, .9, .1, .3
ky        lfo       .55, .35, 1                ; the mouse of the original moved up and down here
ky        =         ky+.5
knotes    init      5                          ; Notes, 1 to 50
gkoffset  init      48                         ; Offset, 24 to 72
gkspacing init      1                          ; Spacing, 0.25 to 6
gkshift   init      12                         ; Shift, -24 to 24
gkPolyLimit init      3                        ; Polyphony, 1 to 24
gklev     init      0.3                        ; Level, 0 to 1
kIncludeEdges init      0                      ; Include edges
ktrig1    =         0                          ; ktrig1 and ktrig2 can be added to ktrig to include triggerings at the boundaries
ktrig2    =         0
kOldy     init      0

kVertDir  init      0                          ; set initial (arbitrary) state for vertical direction (0=bottom to top, 1=top to bottom)
; UPPER AND LOWER BARRIERS
          if kVertDir==0 then                  ; if vertical direction is bottom to top...
ktrig1    trigger   ky, kOldy, 1               ; if current y position is less than previous y position - i.e. top edge barrier has been bounced against - generate a trigger
          if ktrig1==1 then                    ; if bounce against top edge has been detected...
kVertDir  =         1                          ; Change direction
          endif
          elseif kVertDir==1 then              ; if vertical direction is top to bottom...
ktrig2    trigger   ky, kOldy, 0               ; if current y position is greater than previous y position - i.e. bottom edge barrier has been bounced against - generate a trigger
          if ktrig2==1 then                    ; if bounce against bottom edge has been detected...
kVertDir  =         0                          ; Change direction 2
          endif
          endif
kOldy     =         ky                         ; previous y position equals current y position (for the next k pass)

ky        =         ky * (knotes + 1)

ktrig     changed   int(ky)
          if kIncludeEdges==1 then
ktrig     =         ktrig+ktrig1+ktrig2
          endif
          schedkwhen ktrig, 0, 0, 2, 0, 2, round(ky), kx, kVertDir
          endin

; SCALE FOR REFLECTION DEPENDENT UPON MIDI NOTE NUMBER (LESS DAMPING FOR HIGHER NOTES)
giScal1   ftgen     0, 0, 128, -27, 0, 0.9, 24, 0.9, 36, 0.85, 48, 0.75, 60, 0.65, 72, 0.35, 84, 0.001, 96, 0.001, 127 ; longer sustaining notes / less damping
giScal2   ftgen     0, 0, 128, -27, 0, 0.983, 24, 0.983, 36, 0.971, 48, 0.939, 60, 0.855, 72, 0.747, 84, 0.364, 96, 0.001, 127 ; shorter sustaining notes / more damping

          instr     2                          ; longer harmonic pluck sound

; polyphony control
gkactive  init      i(gkactive) + 1            ; INCREMENT NOTE COUNTER
          if gkactive>i(gkPolyLimit) then      ; IF POLYPHONY IS EXCEEDED (THROUGH THE ADDITION OF NEW NOTE)
          turnoff                              ; REMOVE THIS NOTE
          endif
krel      release                              ; IF NOTE HELD = 0, IF NOTE RELEASED = 1
ktrig     trigger   krel, 0.5, 0               ; WHEN RELEASE FLAG CROSSES 0.5 UPWARDS, I.E. NOTE HAS BEEN RELEASED...
          if ktrig==1 then
gkactive  =         gkactive - 1               ; ...DECREMENT ACTIVE NOTES COUNTER
          endif

aRelEnv   linsegr   1, 0.2, 0

inum      limit     i(gkoffset) + (p4 * i(gkspacing)) + (p6 * i(gkshift)), 0, 127

aEnv      linsegr   0, 0.005, 1, p3-0.105, 1, 0.1, 0 ; amplitude envelope
iPlk      =         p5                         ; point at which to pluck the string
iDtn      random    -0.05, 0.05                ; random detune
irefl     table     inum, giScal1              ; read reflection value from giScal table according to note number
aSig      wgpluck2  0.58, gklev, cpsmidinn(inum+iDtn), iPlk, irefl ; generate Karplus-Strong plucked string audio
kcf       expon     cpsoct(rnd(6)+6), p3, 50   ; filter cutoff frequency envelope
aSig      clfilt    aSig, kcf, 0, 2            ; butterworth lowpass filter
aL, aR    pan2      aSig * aEnv * aRelEnv, p5  ; random panning
          outs      aL, aR                     ; send audio to outputs
gaRvbSendL =         gaRvbSendL + aL*0.1
gaRvbSendR =         gaRvbSendR + aR*0.1
          endin

          instr     201                        ; reverb instrument
aL, aR    reverbsc  gaRvbSendL, gaRvbSendR, 0.85, 7000
          outs      aL, aR
          clear     gaRvbSendL, gaRvbSendR
          endin
</CsInstruments>
<CsScore>
i 1   0 40  ; sense collisions with barriers
i 201 0 40  ; reverb instrument
</CsScore>
</CsoundSynthesizer>
