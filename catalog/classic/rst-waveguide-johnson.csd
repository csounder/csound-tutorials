<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-waveguide-johnson.csd: A Waveguide in Tune
; Aaron Krister Johnson. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

; ; scale amplitude:

          instr     1

; Fork of pluck/waveguide code originally from Victor Lazzarini
; ideas taken from 'guitar.csd'

iamp      =         ampdb(p4)                   ; amplitude (dB)
ipch      =         p5                          ; fundamental
ipanr     =         sqrt(p6)
ipanl     =         sqrt(1-p6)
imix      =         p7
; extra user parameters
iatt      =         p8
idec      =         p9
isus      =         p10
irel      =         p11
iexccf    =         p12
iwgdec    =         p13                         ; decay factor in dB/sec
ipkpos    =         p14                         ; pick-up position
; end extra user parameters

ipi       =         -4*taninv(-1)               ; constant for PI
idts      =         sr/ipch                     ; total delay time (samples)
idtt      =         int(sr/ipch)                ; truncated delay time
idel      =         idts/sr                     ; delay time (secs)
ifac      init      1                           ; decay shortening factor (fdb gain)
is        init      0.5                         ; loss filter coefficient
igf       pow       10, -iwgdec/(20*ipch)       ; gain required for a certain decay
ig        =         cos(ipi*ipch/sr)            ; unitary gain with s=0.5

; conditional branching based on decay:
          if igf > ig igoto stretch             ; if decay needs lengthening
ifac      =         igf/ig                      ; if decay needs shortening
          goto resume

stretch:
icosfun   =         cos(2*ipi*ipch/sr)
ia        =         2 - 2*icosfun
ib        =         2*icosfun - 2
ic        =         1 - igf*igf
id        =         sqrt(ib*ib - 4*ia*ic)
is1       =         (-ib + id)/(ia*2)
is2       =         (-ib - id)/(ia*2)
is        =         (is1 < is2 ? is1 : is2)

resume:
ax1       init      0                           ; filter delay variable
apx1      init      0                           ; allpass fwd delay variable
apy1      init      0                           ; allpass fdb delay variable

idtt      =         ((idtt+is) > (idts) ? idtt - 1: idtt)
ifd       =         (idts - (idtt + is))        ; fractional delay
icoef     =         (1-ifd)/(1+ifd)             ; allpass coefficient

; noise for excitation
kexcenv   linseg    0, iatt, iamp, idec, isus*iamp, p3-(iatt+idec+irel), isus*iamp, 0.01, 0
anoise    pinkish   kexcenv
aexcr     tone      anoise, iexccf
aexcr     balance   aexcr, anoise

; wguide
kwgamp    expsegr   0.001, 0.001, iamp, p3-(iatt+irel), iamp, irel*2, 0.001 ; envelope
adump     delayr    1
adel      deltapn   idtt
aflt      =         (adel*(1-is) + ax1*is)*ifac ; LP filter
ax1       =         adel
alps      =         icoef*(aflt - apy1) + apx1  ; AP filter
apx1      =         aflt
apy1      =         alps
; pickup position stuff:
ipkpr     =         (1-ipkpos)*idtt
ipkpl     =         ipkpos*idtt
ipkpr     =         (ipkpr == 0 ? ipkpl : ipkpr)
ipkpl     =         (ipkpl == 0 ? ipkpr : ipkpl)
apkupr    deltapn   ipkpr                       ; right-going wave pickup
apkupl    deltapn   ipkpl                       ; left-going wave pickup

          delayw    alps+aexcr
aout      dcblock   (apkupr+apkupl)
          outs      aout*kwgamp*ipanl*imix, aout*kwgamp*ipanr*imix
          endin
</CsInstruments>
<CsScore>
i 1 0   7.5 -1 450        .25 .31 0.207 0 0 3.3 700  7  0.05
i 1 0   7.5 -1 800        .75 .31 0.207 0 0 3.3 700  7  0.05
i 1 0.3 7.5 -1 200        .05 .51 0.067 0 0 3.3 900  7  0.25
i 1 0.3 7.5 -1 350        .95 .51 0.067 0 0 3.3 900  7  0.25
i 1 5   7.5 -2 450        .25 .31 0.207 0 0 3.3 700  10 0.05
i 1 5   7.5 -2 800        .75 .31 0.207 0 0 3.3 700  10 0.05
i 1 5.3 7.5 -2 200        .05 .51 0.067 0 0 3.3 900  11 0.25
i 1 5.3 7.5 -2 350        .95 .51 0.067 0 0 3.3 900  11 0.25
i 1 5.6 1.5 -4 560.25     .05 .4  0.05  . . 1.3 1700 15 0.05
i 1 5.6 1.5 -4 900        .95 .   .     . . 1.3 1700 15 0.05
i 1 5.9 1.5 -4 653.625    .05 .   .     . . 1.3 1700 15 0.05
i 1 5.9 1.5 -4 1143.84375 .95 .   .     . . 1.3 1700 15 0.05
i 1 6.2 1.5 -4 490.21875  .05 .   .     . . 1.3 1700 15 0.05
i 1 6.2 1.5 -4 898.734375 .95 .   .     . . 1.3 1700 15 0.05
i 1 6.5 7.5 -2 450        .25 .31 0.207 0 0 3.3 700  7  0.05
i 1 6.5 7.5 -2 800        .75 .31 0.207 0 0 3.3 700  7  0.05
i 1 6.9 7.5 -2 200        .05 .51 0.067 0 0 3.3 900  7  0.25
i 1 6.9 7.5 -2 350        .95 .51 0.067 0 0 3.3 900  7  0.25
</CsScore>
</CsoundSynthesizer>
