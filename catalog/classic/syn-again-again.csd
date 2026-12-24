<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-again-again.csd: Again and Again
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giCount   =         0
gaLeft    init      0
gaRight   init      0

          instr     again
iDur      random    1, 3
p3        =         iDur
giCount   =         giCount+1
kTime     times
kLast     release                                 ; returns 1 in the last k-cycle of this instance
          if kLast==1 && kTime<38 then
          event     "i", "again", 0, 1
          endif

iamp      active    1                             ; scale amplitudes
knotes    randh     12, .1, 2                     ; frequencies
knotes    =         abs(int(knotes))*.01          ; scale random values between .01 and .11
koct      randh     3, .1, 2
knotes    =         knotes+int(koct)
aEnv      expseg    0.01, 0.01, 1/iamp, p3, 0.01  ; output envelope
a1        oscili    aEnv, cpspch(7+knotes), 1     ; output signal generator using cpspch
apan      jspline   1, 1, 2                       ; panning
          outs      a1*abs(apan)*.5, a1*(1-abs(apan))*.5 ; putput signal

gaLeft    =         a1*abs(apan)*.5               ; patch signal to gaLeft
gaRight   =         a1*(1-abs(apan))*.5           ; patch signal to gaRight
          endin

          instr     fx_processor                  ; processes the signal from the above instrument
aL        comb      gaLeft, 4, .35                ; add feedback delay to left channel
aR        comb      gaRight, 4, .17               ; add feedback delay to right channel
          outs      aL, aR                        ; output left and right
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1 .5 .25
i "again" 0 1

i "fx_processor" 0 45
</CsScore>
</CsoundSynthesizer>
