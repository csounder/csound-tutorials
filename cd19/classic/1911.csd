<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1911.csd: Roland TB-303 Emulator
; Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 19. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          instr     1                 ; BASSLINE
; ROLAND TB-303 BASSLINE EMULATOR
; INITIAL SETTINGS; CONTROL THE OVERALL CHARACTER OF THE SOUND
imaxfreq  =         1000              ; MAX.FILTER CUTOFF FREQ. WHEN IENVMOD = 0
imaxsweep =         10000             ; SR/2... MAX.FILTER FREQ. AT KENVMOD & KACCENT= 1
ireson    =         1                 ; SCALE THE RESONANCE AS YOU LIKE (YOU CAN MAKE THE FILTER TO OSCILLATE...)
; INIT VARIABLES; DON'T TOUCH THIS!
itranspose =         p15              ; 1 RAISE THE WHOLE SEQ. 1 OCTAVE, ETC.
iseqfn    =         p16
iaccfn    =         p17
idurfn    =         p18
imaxamp   =         p19               ; MAXIMUM AMPLITUDE. 1 IS FULL SCALE
ibpm      =         p14               ; 4/4 BARS PER MINUTE (OR BEATS?)
inotedur  =         15/ibpm
icount    init      0                 ; SEQUENCE COUNTER (FOR NOTES)
icount2   init      0                 ; ID. FOR DURATIONS
ipcount2  init      0
idecaydur =         inotedur
imindecay =         (idecaydur<.2 ? .2 : idecaydur) ; SET MINIMUM DECAY TO .2 OR INOTEDUR
ipitch    table     0,iseqfn          ; FIRST NOTE IN THE SEQUENCE
ipitch    =         cpspch(itranspose + 6 + ipitch/100)
kaccurve  init      0
kfco      line      p4, p3, p5
kres      line      p6, p3, p7
kenvmod   line      p8, p3, p9
kdecay    line      p10, p3, p11
kaccent   line      p12, p3, p13
start:
; PITCH & PORTAMENTO FROM THE SEQUENCE
ippitch   =         ipitch
ipitch    table     ftlen(iseqfn)*frac(icount/ftlen(iseqfn)),iseqfn
ipitch    =         cpspch(itranspose + 6 + ipitch/100)
          if        ipcount2!=icount2 goto noslide
kpitch    linseg    ippitch, .06, ipitch, inotedur-.06, ipitch
          goto      next
noslide:
kpitch    =         ipitch
next:
ipcount2  =         icount2
          timout    0,inotedur,contin
icount    =         icount + 1
          reinit    start
          rireturn
contin:
; ACCENT DETECTOR
iacc      table     ftlen(iaccfn)*frac((icount-1)/ftlen(iaccfn)), iaccfn
          if        iacc==0 goto noaccent
ienvdecay =         0                 ; ACCENTED NOTES ARE THE SHORTEST ONES
iremacc   =         i(kaccurve)
kaccurve  oscil1i   0, 1, .4, 3
kaccurve  =         kaccurve+iremacc  ; SUCCESSIVE ACCENTS CAUSE HYSTERICAL RAISING CUTOFF
          goto      sequencer
noaccent:
kaccurve  =         0                 ; NO ACCENT & "DISCHARGES" ACCENT CURVE
ienvdecay =         i(kdecay)
sequencer:
aremovedc init      0                 ; SET FEEDBACK TO 0 AT EVERY EVENT
imult     table     ftlen(idurfn)*frac(icount2/ftlen(idurfn)),idurfn
          if        imult!=0 goto noproblemo ; COMPENSATE FOR ZERO PADDING IN THE SEQUENCER
icount2   =         icount2 + 1
          goto      sequencer
noproblemo:
ieventdur =         inotedur*imult
; TWO ENVELOPES
kmeg      expseg    1, imindecay+((ieventdur-imindecay)*ienvdecay), ienvdecay+.000001
kveg      linen     1, .01, ieventdur, .016 ; ATTACK SHOULD BE 4 MS. BUT THERE WOULD BE CLICKS...
; AMPLITUDE ENVELOPE
kamp      =         kveg*((1-i(kenvmod)) + kmeg*i(kenvmod)*(.5+.5*iacc*kaccent))
; FILTER ENVELOPE
ksweep    =         kveg * (imaxfreq + (.75*kmeg+.25*kaccurve*kaccent)*kenvmod*(imaxsweep-imaxfreq))
kfco      =         20 + kfco * ksweep ; CUTOFF ALWAYS GREATER THAN 20 HZ ...
kfco      =         (kfco > sr/2 ? sr/2 : kfco) ; COULD BE NECESSARY
          timout    0, ieventdur, out
icount2   =         icount2 + 1
          reinit    contin
out:
; GENERATE BANDLIMITED SAWTOOTH WAVE
abuzz     buzz      kamp, kpitch, sr/(4*kpitch), 1 ,0 ; BANDLIMITED PULSE (UP TO SR/4)
asaw      integ     abuzz,0
asawdc    atone     asaw,1
; RESONANT 4-POLE LPF
kfcn      =         kfco/sr           ; FREQUENCY NORMALIZED (0, 1/4)
kcorr     =         1-4*kfcn          ; SOME EMPIRICAL TUNING...
kres      =         kres/kcorr        ; MORE FEEDBACK FOR HIGHER FREQUENCIES
ainpt     =         asawdc - aremovedc*kres*ireson
alpf      tone      ainpt,kfco
alpf      tone      alpf,kfco
alpf      tone      alpf,kfco
alpf      tone      alpf,kfco
aout      balance   alpf,asawdc       ; <- BALANCE CAUSES CLICKS,
; BUT IT IS THE FASTEST SOLUTION TO AMPLITUDE PROBLEMS ;-)
; FINAL OUTPUT ... AT LAST!
aremovedc atone     aout,10
          outall    imaxamp*aremovedc
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                                               ; sine wave
f3   0  8193  8 0 512 1 1024 1 512 .5 2048 .2 4096 0                             ; accent curve
f4   0  16    -2 12 24 12 14 15 12 0 12 12 24 12 14 15 6 13 16                   ; sequence of pitches, 6.00 + p/100
f5   0  32    -2 0 1 0 0 0 0 0 0 0 1 0 1 1 1 0 0 0 1 0 0 1 0 1 1 1 1 0 0 0 0 0 1 ; accents
f6   0  16    -2 2 1 1 2 1 1 1 2 1 1 3 1 4 0 0 0                                 ; durations, 1 = one note, 2 = two tied notes. fill with zeros
f7   0  8     -2 10 0 12 0 7 10 12 7                                             ; pitches
f8   0  16    -2 1 0                                                             ; accents
f9   0  2     -2 16 0                                                            ; durations
f10  0  8     -2 0 12 0 0 12 0 0 12                                              ; pitches
f11  0  8     -2 1 1 1 1 1 1 1 1                                                 ; accents
f12  0  8     -2 1 1 1 1 1 1 1 1                                                 ; durations

; KNOB POSITIONS: INITIAL AND FINAL VALUES FROM 0 TO 1
; ins  strt  dur  cut1  cut2  res1  res2  env1  env2  dec1  dec2  acc1  acc2  bpm  oct  pch  acc  dur  amp
i 1    0     16   .1    .3    .2    .2    .1    .4    .05   .8    0     0     120  2    7    8    9    .3
i 1    0     16   0     1     .5    1     .1    .4    1     1     1     1     120  0    4    5    6    .15
i 1    16    16   .2    1     .5    1     .1    .1    .5    1     .5    1     120  2    7    8    9    .25
i 1    24    16   .5    1     .5    .5    .5    .5    .5    .5    0     0     120  0    10   11   12   .2
i 1    32    16   .5    1     .95   1     1     .9    1     .1    .5    1     120  0    4    5    6    .2
</CsScore>
</CsoundSynthesizer>
