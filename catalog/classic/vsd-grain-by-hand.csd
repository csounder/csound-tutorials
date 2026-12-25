<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-grain-by-hand.csd: Virtual Sound: Grains without a Grain Opcode
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; grain1.orc

          instr     1
          setksmps  1
iskip1    init      0
iskip2    init      0
iamp      =         p4
ifrq      =         p5
ifrqrnd   =         p5/20
idur      =         p6                                 ; grain duration: each grain is followed by
; a pause, itself lasting idur seconds
iatkdec   =         p7                                 ; rise time and decay time (symmetrical envelopes)

label:

kenv1     linseg    0, iatkdec, iamp, idur-iatkdec*2, iamp, iatkdec, 0, idur, 0
; the grain envelope is followed by a pause, of the same     ; ; duration as the grain duration

kfrqrnd   rand      ifrqrnd, -1                        ; random frequency values
a1        oscili    kenv1, ifrq+kfrqrnd, 1             ; grain signal

          timout    0, idur*2, contin                  ; these opcodes "re-initialize"
; the grain envelope every
; idur*2 seconds.
          reinit    label                              ; that way, many grains are generated for each note in the
contin:
          rireturn                                     ; score (see section 17.3)

kenvt     linseg    0, p3*.25, 1, p3*.5, 1, p3*.25, 0  ; overall amplitude envelope
          outall    a1*kenvt
          endin
</CsInstruments>
<CsScore>
; grain1.sco
f 1 0 4096 10 1
; ins act note_dur amp frq grain_dur rise/dec time
i 1 0  5 .214 1000 .02  .005
i 1 .1 5 .    1002 .023 .005
i 1 .2 5 .    1001 .018 .005
i 1 .3 5 .    999  .015 .005
i 1 .4 5 .    998  .011 .005
</CsScore>
</CsoundSynthesizer>
