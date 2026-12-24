<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bouncing-noise.csd: Noise That Repeats Itself
; Jacob Joaquin. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1

iamp      =         30
icps      =         cpsmidinn(p4)
icps1     =         icps * 1.1649432      ; CENTER FREQUENCIES FOR BANK
icps2     =         icps1 * 1.1649432     ; OF FILTERS
icps3     =         icps2 * 1.1649432
arnd      rand      iamp, -1              ; WHITE NOISE
aflt1     reson     arnd, icps1, (50), 1  ; BANK 'O FILTERS
aflt2     reson     aflt1, icps2, (50), 0
aflt3     reson     aflt2, icps3, (50), 0
afltbk    balance   aflt3, arnd           ; RESCALE THE OUTPUT
kcf1      oscil1    0.0, icps, (5.0), 5   ; VARY THE CENTER FREQUENCY
kcfval    =         icps + kcf1
kbw1      oscil1    0.0, 50, (5.0), 5     ; AND THE BANDWIDTH
kbwval    =         icps + kbw1
aflt4     reson     afltbk, kcfval, kbwval, 0 ; ON THIS LAST FILTER
abal      balance   aflt4, arnd           ; RESCALE IT AGAIN
idur      =         0.01                  ; INITIALIZE FOR RAPID REPETITION
incr      =         16
incval    =         100/(5.0)

reset:
          timout    0.0, idur, contin     ; TOP OF THE LOOP

incr      =         incr + incval         ; INCREMENT COUNTER
idur      table     incr, 2, 0, 1         ; ACCESS THE TABLE
          reinit    reset                 ; REINITIALIZE TO ALLOW TIMOUT TO PLAY AGAIN

contin:
idr       =         idur                  ; CHECK TO SEE HOW LONG IDUR IS

          if idr <= .005 igoto env        ; PASS THE SIGNAL OUT, ELSE
idr       =         .005                  ; SET THE DURATION TO .005

; DYNAMIC ENVELOPE FOR EACH ITERATION
env:
asig      linen     abal, idr*.8, idr, idr*.2
          rireturn                        ; RETURN TO TOP OF LOOP

imax      =         10*p5/127
kgate     linenr    imax, 0, 1, .01
          outall    asig*kgate

          endin
</CsInstruments>
<CsScore>
; CRICKETS SCORE GARTH MOLYNEUX
;          p3 = duration        p4 = amplitude
; p5 = PITCH IN PCH
; p6 = BAND WIDTH FOR FIXED RESONS

; SINE WAVE
f 1 0.0 512 10 1

; LINEAR RISE
f 2 0.0 513 7 0 513 1

; EXPONENTIAL RISE
f 3 0.0 512 5 .001 512 1

; ATTACK FUNCTION
f 4 0.0 513 5 .001 128 .95 128 .7 257 1

; LINEAR FALL
f 5 0.0 512 7 1 512 0

f 100 0 128 7 0 128 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 .000305
i 1 0.6 0.66 55 .000244
i 1 1.2 0.66 60 .000275
i 1 1.8 0.66 63 .000259
i 1 2.4 0.66 67 .00029
i 1 3   0.66 72 .000336
i 1 3.6 0.66 70 .000275
i 1 4.2 1.32 67 .000244
i 1 5.4 3    48 .000259
i 1 5.4 3    60 .000259
i 1 5.4 3    63 .000259
i 1 5.4 3    67 .000259
e
</CsScore>
</CsoundSynthesizer>
