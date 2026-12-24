<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-zhang-pans.csd: Five Ways to Pan
; Shengzheng Zhang. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Generate a sinewave table.
giwave    ftgen     1, 0, 1024, 10, 1
; Generate two empty tables for adsynt.
gifrqs    ftgen     2, 0, 32, 7, 0, 32, 0
; A table for freqency and amp parameters.
giamps    ftgen     3, 0, 32, 7, 0, 32, 0

gareverb  init      0
gacrush   init      0
gadelay   init      0

gaflange  init      0

; instruments

          instr     1                          ; env controlled lfo panning

kenvpan   madsr     0.1, 0.5, 0.3, 2
kenvamp   madsr     0.1, 0.6, 0.2, 2
klfopan   lfo       1, 4*kenvpan               ; kenvpan modulating the speed of lfo
klfopw    lfo       1, 8                       ; pwm
iamp      =         6500*p5/127
kpitch    =         cpsmidinn(p4)
kpan      =         (klfopan+0.5)*kenvpan

a1        vco2      iamp*kenvamp, kpitch, 10, 1*(klfopw + 0.5) ; setting pwm and bias 0.5 into the lfo
af        mvclpf3   a1, 500+5000*kenvpan, 0.3
          outs      (af*(1+kpan))/3948, (af*(1-kpan))/3948
ksendrate =         0.1
as        =         ksendrate*af
          vincr     gareverb, as

; send to delay
ksendrated =         0.1
asd       =         ksendrated*a1
          vincr     gadelay, asd

; send to reverb
ksendrater =         0.2
asr       =         ksendrater*a1
          vincr     gareverb, asr

          endin

          instr     2                          ; random hold pan

kenvctf   madsr     0.05, 0.2, 0.3, 0.3
iamp      =         3000*p5/127
kenvamp   madsr     0.01, 0.8, 0.6, 0.3
kpitch    =         cpsmidinn(p4)
ktrig     madsr     0.001, 0.001, 0, 0.001     ; small triggering signal by midi
kpanr     trandom   ktrig, 0, 127              ; triggering random value from 0 to 127
kpan      =         kpanr/128                  ; make random value to the range of 0-1
kweight   =         0.5                        ; weight the output range

a1        vco2      iamp*kenvamp, kpitch       ; setting pwm and bias 0.5 into the lfo
af        mvclpf3   a1, 500+5000*kenvctf, 0.1
          outs      (af*(1+kpan*kweight))/3948, (af*(1-kpan*kweight))/3948
ksendrate =         0.3
as        =         ksendrate*af
          vincr     gareverb, as

; send to delay
ksendrated =         0.6
asd       =         ksendrated*af
          vincr     gadelay, asd
          endin

          instr     3                          ; discrete panning ,Plucked Bass

kenvctf   madsr     0.01, 0.2, 0.3, 0.3
iamp      =         80000*p5/127
kenvamp   madsr     0.01, 0.6, 0.2, 0.3
kpitch    =         cpsmidinn(p4)
ipitch    =         cpsmidinn(p4)
ipan      =         0.2                        ; descrete panning with a constant

a1        pluck     kenvamp*iamp, kpitch, ipitch, 0, 1
af        mvclpf3   a1, 500+2000*kenvctf, 0.1  ; filter
af        clip      af, 0, 30000
          outs      (af*(1+ipan))/3948, (af*(1-ipan))/3948

; send to delay
ksendrated =         0.3
asd       =         ksendrated*af
          vincr     gadelay, asd

; send to reverb
ksendrater =         0.1
as        =         ksendrater*af
          vincr     gareverb, as

; send to crush
ksendratec =         0.4
asc       =         ksendratec*af
          vincr     gacrush, asc

          endin

          instr     4                          ; equal power panning

kenvpitch madsr     2, 0.2, 1, 0.5
klfopitch lfo       1, 6
iamp      =         8000*p5/127
kenvamp   madsr     1, 0.2, 1, 1
kpitch    =         cpsmidinn(p4)
klfo      lfo       1, 3
kleft     =         sqrt(1+klfo)               ; equal power
kright    =         sqrt(1-klfo)

; getting this setup from adsynt.csd

; Generate 5 voices.
icnt      =         5
; Init loop index.
index     =         0

; Loop only executed at init time.
loop:
; Define non-harmonic partials.
ifreq     pow       index + 1, 2
; Define amplitudes.
iamp      =         1 / (index+1)
; Write to tables.
          tableiw   ifreq, index, gifrqs
; Used by adsynt.
          tableiw   iamp, index, giamps

index     =         index + 1
; Do loop/
          if (index < icnt) igoto loop

a1        adsynt    kenvamp*iamp*2000, kpitch+(klfopitch*kenvpitch*0.01*kpitch), giwave, gifrqs, giamps, icnt
          outs      (a1*kleft)/3948, (a1*kright)/3948

; send to delay
ksendrated =         1
asd       =         ksendrated*a1
          vincr     gadelay, asd

; send to reverb
ksendrater =         0.6
asr       =         ksendrater*a1
          vincr     gareverb, asr

; send to crush
ksendratec =         0.4
asc       =         ksendratec*a1
          vincr     gacrush, asc

; send to flange
ksendratef =         0.2
asf       =         ksendratec*a1
          vincr     gaflange, asf

          endin

; effects

          instr     96                         ; overdrive

          denorm    gacrush
gacrush   =         gacrush/6                  ; less volume of crush

aoutxl    init      0
aoutxr    init      0
kampdiv   =         35                         ; even less volumn of crush

aout      chebyshevpoly gacrush, 0.3, 0.1, 0.05, 0.01 ; chebyshev style waveshaping
aoutr     vdelay    aout, 30, 50               ; haas effect
aoutxl    limit     aout, 0, 50000             ; drive limiter
aoutxr    limit     aoutr, 0, 50000
aoutxl    =         aoutxl/kampdiv
aoutxr    =         aoutxr/kampdiv

          outs      aoutxl/3948, aoutxr/3948

; send to delay
ksendrated =         0.5
asd       =         ksendrated*aoutxl
          vincr     gadelay, asd

; send to reverb
ksendrater =         0.4
asr       =         ksendrater*aoutxl
          vincr     gareverb, asr
          clear     gacrush

          endin

          instr     97                         ; flanger

adell     lfo       0.3, 0.1
adell     =         adell +2
adelr     vdelay    adell, 150, 5000           ; shift right lfo delay time to right flanger
a1        flanger   gaflange, adell, 0.3       ; flanger due to lfo delay time
a2        flanger   gaflange, adelr, 0.3
a1        clip      a1, 0, 25000
a2        clip      a2, 0, 25000
          outs      (a1/2)/3948, (a2/2)/3948

; send to reverb
ksendrater =         0.4
asr       =         ksendrater*a1
          vincr     gareverb, asr

          clear     gaflange
          endin

          instr     98                         ; delay + modulated delaytime, kind of chorusing?
kfdbk     =         0.8
adelay    =         gadelay
adltlfo   lfo       1, 0.6
adltm     init      2
kdlt      =         250 + adltlfo*adltm
; delay line
adelay1   vdelay    adelay  * kfdbk, kdlt, 1000
adelay2   vdelay    adelay1 * kfdbk, kdlt/1.5, 1000
adelay3   vdelay    adelay2 * kfdbk, kdlt/2, 1000
adelay4   vdelay    adelay3 * kfdbk, kdlt/2.5, 1000

adelayL   =         adelay1 + adelay3
adelayR   =         adelay2 + adelay4

krsend    =         0.3
          vincr     gareverb, (adelayL+adelayR)*krsend
          clear     gadelay

          outs      (adelayL/2)/3948, (adelayR/2)/3948
          endin

          instr     999
          endin

          instr     99                         ; reverb send

          denorm    gareverb

al, ar    reverbsc  gareverb, gareverb, 0.85, 15000
          outs      (al/1.5)/3948, (ar/1.5)/3948
          clear     gareverb
          endin
</CsInstruments>
<CsScore>
f 4 0 16384 10 1  ; sine wave.
f 5 0 16384 10 1 0.5 0.3 0.23 0.1 0.12, 0.05 0.04
i 96 0 14
i 97 0 14
i 98 0 14
i 99 0 14
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 4 26.4 0.66 48 100
i 4 27   0.66 55 80
i 4 27.6 0.66 60 90
i 4 28.2 0.66 63 85
i 4 28.8 0.66 67 95
i 4 29.4 0.66 72 110
i 4 30   0.66 70 90
i 4 30.6 1.32 67 80
i 4 31.8 3    48 85
i 4 31.8 3    60 85
i 4 31.8 3    63 85
i 4 31.8 3    67 85
</CsScore>
</CsoundSynthesizer>
