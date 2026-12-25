<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-shrinking-sine.csd: A Sine inside a Sine inside a Sine
; Josep M. Comajuncosas. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; N-synth - another synth
; Josep M Comajuncosas / Aug'2000

; initial settings; control the overall character of the sound
iportime  =         .06          ; slide time for legato notes
imaxamp   =         20000        ; maximum amplitude. Max 32768 for 16 bit output

; read controls from zak space
kfco      init      .3
kres      init      .2
kenvmod   init      .5
kdecay    init      .3
kpan      init      .5

; init variables; donÂ´t touch this!
ipid2     =         .5*3.14159265358979
icps      init      p4           ; cpspch(p4)

; Skip rest of initialization on tied note:
          tigoto    tieskip

; Init pitch for untied note
kcps      init      icps
; Drift towards target pitch
kcps      port      icps, iportime, icps

; LFO SECTION

klfo1     lfo       1, .1345, 0
klfo2     lfo       1, .1712, 0

; EG SECTION

keg1      expseg    0.000001, .3, 1, 5, .7, 20, 0.000001
keg2      =         1            ; xadsr .3, 10, 0.000001, 0

; kmeg expon 1, imindec + (idectime-imindec)*i(kdecay), 0.000001
; filter envelope
; kfco = 50+kfco*((2300-1600*kenvmod)+kmeg*(700+1500*kfco+(1500+kfco*(44100/2-6000))*kenvmod))

; VOLUME & FILTER ENVELOPES (you could define any other env. here)
kamp      =         keg1
kfco      =         10000*keg2
kfco      =         0.01         ; controller 1, 0.01 to 1
kfco      tonek     kfco, 5
kfco      =         kfco * 5000
; VCO1 SECTION (IFS oscil, sine to noise)

kcount    =         0            ; counter for iterations.
; Keep inb small to reduce processing time!
; high inb add harmonic content (or noise, near the chaotic regime)
inb       =         15

kir       init      1.625        ; controller 2, 0.1 to 3.15
kirw      init      1.625        ; controller 3, 0.1 to 3.15

kir1      tonek     kir, 5
kirf      tonek     kirw, 5

oscil:
aosc      oscili    1, kcps, 1
          rigoto    end

ar        =         kir + kirw*aosc ; cyclic ar to get an arbitrary pitched wave

ax        =         1            ; reinit initial condition

iter:
ax        =         sin(ar * ax)
kcount    =         kcount + 1
          if kcount < inb goto iter

avco      =         ax
; avco dcblock ax
; avco = aosc

; VCO2 SECTION (chorus to make the sound thicker)

; chorusing by downshifting & upshifting an octave
; with some processing in the way

avco2     init      0
areal, aimag hilbert   avco + .4*avco2

asin      oscili    1, kcps/2*(1+.001*klfo1), 1
acos      oscili    1, kcps/2*(1+.001*klfo2), 1, .25

amod1     =         areal * acos
amod2     =         aimag * asin

adownshift =         (amod1 - amod2) * 0.707

areal2, aimag2 hilbert   adownshift

avco2     =         areal2^2-aimag2^2

avco0     =         .5*(avco + avco2)

; VCF section (overdrive1+vcf1+overdrive2)
kovdrv1   init      32.2         ; controller 7, 1 to 40
avco0     =         tanh(kovdrv1*avco0)

klowmix   init      0.5          ; controller 4, 0 to 1
khighmix  init      0.5          ; controller 5, 0 to 1
kbandmix  init      0.5          ; controller 6, 0 to 1

alow, ahigh, aband svfilter  avco0, kfco, 30, 1

alow      balance   alow, avco   ; 0
ahigh     balance   ahigh, avco  ; 0
aband     balance   aband, avco  ; 0

avco0     =         .33*(alow*klowmix + ahigh*khighmix + aband*kbandmix)

kovdrv2   init      10.5         ; controller 8, 1 to 20
aout      =         tanh(kovdrv2*avco0)

tieskip:
aout      =         aout*kamp*imaxamp
; outs sin(ipid2*kpan)*aout, cos(ipid2*kpan)*aout
          outall    aout/32768

end:
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1  ; sine [-1,1]
f 2 0 8192 19 1 1 0 1  ; sine [0,1]
f 3 0 16384 9 1 1 90  ; cosine

i 1.01 0  -5 220
i 1.01 5  -5 440
i 1.01 10 5  880
i 1.01 16 -4 110
i 1.01 20 -4 165
i 1.01 24 6  55
e
</CsScore>
</CsoundSynthesizer>
