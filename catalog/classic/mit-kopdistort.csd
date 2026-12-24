<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-kopdistort.csd: Moving Distortion
; Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; COMPUTER MUSIC -- FIRST PROJECT

gimaxamp  =         .977

          instr     1
; A MODULATING DISTORTION INSTRUMENT USING TRANSFER FUNCTIONS
; p3            =         duration
; p4            =         amplitude (1 = full volume)
; p5            =         fundamental pitch in oct.int format
; p6            =         timbre control (1 = full timbre at start)
; p7            =         timbre modulation frequency (cps)
; p8            =         timbre modulation depth (0 to 1)

; f2            =         xfer function
; f3            =         volume adjustment for xfer function
; f4            =         envelope rise function
; f5            =         coarse sine function for modulator
; f6            =         function for fundamental

kamp      envlpx    p4, 0.2*p3, p3, 0.7*p3, 4, -.2, .01
; A NICE SHARP RISE (F4),
; SLOW DECAY ENVELOPE
; WHICH SCALES FINAL OUTPUT

ktmod     oscil     p8, p7, 5                 ; TIMBRE MODULATOR, SINE (COARSE)

kfamp     =         p6 * (1 - ktmod) * .5

aindx     oscil     kfamp, cpspch(p5), 6      ; FUNDAMENTAL (F6), MODULATED,
; IS INDEX FOR XFER FUNCTION

axfer     tablei    aindx, 2, 1, .5, 1        ; TRANSFER FUNCTION (F2)
; INDEX HAS MAX OF -.5 TO +.5
; OFFSET = .5, WITH WRAPAROUND
; OUTPUT HAS MAX OF -1 TO +1

          if kfamp >= .5 kgoto wrap
ksind     =         kfamp / .5 * ftlen(3)
kscal     tablei    ksind, 3                  ; FIND SCALING VALUE THAT WILL BRING
          kgoto putout                        ; OUTPUT OF XFER ALWAYS -1 TO +1

wrap:                                         ; IF INDEX IS WRAPPING AROUND,
kscal     =         1                         ; IT'S HITTING MAX XFER, SO USE
; SCALE OF 1.

putout:
axnorm    =         axfer / kscal
asig      =         axnorm * gimaxamp * kamp  ; SCALE FINAL OUTPUT SIGNAL BY ENVELOPE
          outall    asig
          endin

          instr     2
; PURE SINE INSRUMENT FOR COMPARISON OF DISTORTION

; p3            =         duration
; p4            =         amplitude (1 = full volume)
; p5            =         fundamental pitch in oct.int format

; f1            =         sine wave
; f4            =         envelope rise shape

kamp      envlpx    p4, 0.2*p3, p3, 0.7*p3, 4, -.2, .01
a1        oscil     kamp, cpspch(p5), 1       ; SIMPLE SINE OSCILLATOR
asig      =         a1 * gimaxamp             ; SCALE OUTPUT SIGNAL SO WE CAN HEAR IT
          outall    asig
          endin
</CsInstruments>
<CsScore>
; A test of the modulating distortion instrument

; FUNCTION DEFINITIONS
f 1 0 1024 10 1  ; PURE SINE FOR INSTR 2

f 2 0 1025 7 0 250 -1 524 1 250 0  ; TRANSFER FUNCTION: RAMP WITH TRIANGS
; FROM -1 TO + 1

f 3 0 33 7 .01 16 1 17 1  ; VOLUME ADJUSTMENT FOR ABOVE XFER
; ACCORDING TO TOTAL DISTORTION INDEX

f 4 0 17 7 0 17 1  ; RAMP FOR ENVELOPE ATTACK

f 5 0 65 10 1  ; COARSE SINE FOR CONTROL SIGNALS

f 6 0 1024 10 1  ; IN THIS CASE, SINCE WE COMPARING,
; WE'LL USE A PURE SINE FOR INSTR 1 TOO

; TEST SCORE
; TIME AND DUR ARE IN SECONDS
; AMP = 1 FOR FULL AMPLITUDE
; PITCH IS IN OCTAVE.INTERVAL FORMAT
; Timbre control is 0 to 1, mod freq in cps, and mod depth 0 to 1.
; (if mod depth = 1, then the timbre will modulate from 0 to twice the value
; OF TIMBRE CONTROL)

;                         timbre     timbre mod
; Inst   Time    Dur     Amp     Pitch   Ctrl Freq    Depth
; First some comparisons of pure tones vs. distortions
i 2 0 3 1 8.01
i 1 3 3 1 8.01 .5 1 .5

; Now show that same timbral effect is independent of overall amplitude
i 2 6 3 .3 7.01
i 1 9 3 .3 7.01 .5 1 .5

; SHOW OFF FULL DISTORTION SWEEP
i 2 12 3 .5 7.05
i 1 15 3 .5 7.05 .5 5 .9

;   AND FAST MODULATION UP   NEAR FULL DISTORTION
i 2 18  3    .3         7.05
i 1 21  3    .3         7.05 .8   10   .2

; Here modulation brings us just to the edge of distortion
i 2 24 3 .5 7.06
i 1 27 3 .5 7.06 .3 2 .7

; AND RETURN TO STARTING PITCH
i 2   30     6  1        8.01
e
</CsScore>
</CsoundSynthesizer>
