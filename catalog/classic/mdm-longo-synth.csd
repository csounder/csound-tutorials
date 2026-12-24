<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-longo-synth.csd: Two VCOs, Two LFOs and Ring Modulation
; Ignacio Longo, after Steven Cook. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

garvb     init      0

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1

icps      =         cpsmidinn(p4)
iamp      =         10000*p5/127

          if (icps>440) kgoto a
          if (icps<=440) kgoto b

a:
kresom    init      0        ; controller 71, 0 to 200
kharmm    init      1.46457  ; controller 72, 1 to 60
kcutoffm  init      5000     ; controller 74, 30 to 6000
kpanfrqm  init      0.01     ; controller 73, .01 to 100
klevel    init      127      ; controller 7, 0 to 127
kpan      oscil     .5, kpanfrqm, 1
kpanlfo   =         kpan+.5

a1        buzz      klevel*8, icps, kharmm, 1
a2        buzz      klevel*8, icps+1, kharmm, 1
a3        buzz      klevel*8, icps-1, kharmm, 1
a4        buzz      klevel*8, icps*.5, kharmm, 1
a5        =         a1+a2+a3+a4
alowp     butterlp  a5, kcutoffm
alowp1    butterlp  alowp, kcutoffm
alowp2    butterlp  alowp1, kcutoffm
alowp3    butterlp  alowp2, kcutoffm
abp       butterbp  a1+a4*2, kcutoffm, kcutoffm*.5
abp1      butterbp  abp, kcutoffm, kcutoffm*.5
abp2      butterbp  abp1, kcutoffm, kcutoffm*.5
abp3      butterbp  abp2, kcutoffm, kcutoffm*.5
amix      =         alowp3+(abp3*kresom)
abal      balance   amix, a5
a6        linenr    abal, .01, .4, .5
          outs      (kpanlfo*a6)/21845, ((1-kpanlfo)*a6)/21845
          kgoto contin

b:
kcutoffm  init      5000     ; controller 74, 30 to 5000
kresom    init      40       ; controller 71, 40 to 200
kpanfrqm  init      0.01     ; controller 73, .01 to 50
kdepthm   init      4.03622  ; controller 72, 0.1 to 500
klevel    init      127      ; controller 7, 0 to 127
iratem    =         10
k1        randh     kdepthm, iratem
klfo      oscil     kdepthm*.5, iratem*.5, 1
kpan      oscil     .5, kpanfrqm*0.6, 1
kpanlfo   =         kpan+.5
a1        vco       klevel*4, icps*2, 2, 0.7, 1, 1/480
a2        foscil    klevel*4, icps*2+10, 1, 2, kdepthm+iratem, 1
a3        pluck     klevel*4+klfo*2, icps+klfo/90, icps, 5, 1
a4        =         a3+a2+a1
a5        butterlp  a4, kcutoffm + k1
a6        rezzy     a5, kcutoffm + k1, kresom
a7        rezzy     a6, kcutoffm + k1, kresom
amix      linenr    a7+a3*3.35, .1, .4, .2
          outs      (amix*kpanlfo)/21845, (amix*(1-kpanlfo))/21845
          kgoto contin

contin:

          endin

          instr     2

icps      =         cpsmidinn(p4)
iamp      =         10000*p5/127

kindex    init      0        ; controller 71, 0 to 8
klforate  init      1.11811  ; controller 72, 1 to 16
kcutoffm  init      5000     ; controller 74, 30 to 6000
kmethod   init      0        ; controller 73, 0 to 127
klevel    init      127      ; controller 7, 0 to 127

          if (kmethod == 0) kgoto direct
          if (kmethod <127) kgoto lfo
          if (kmethod == 127) kgoto random

direct:
kreson    table     kindex, 6
          kgoto contin

lfo:
kindex    phasor    klforate
kreson    table     kindex*8, 6
          kgoto contin

random:
kindex    randh     int(7), klforate
kreson    table     abs(kindex), 6
          kgoto contin

contin:
a1        buzz      klevel*9, kreson, 30, 1
a2        buzz      klevel*9, kreson+1, 30, 1
a3        buzz      klevel*9, kreson-1, 30, 1
a4        buzz      klevel*9, kreson*.5, 30, 1
a5        =         a1+a2+a3+a4
alowp     butterlp  a5, kcutoffm
alowp1    butterlp  alowp, kcutoffm
alowp2    butterlp  alowp1, kcutoffm
alowp3    butterlp  alowp2, kcutoffm
abp       butterbp  a1+a4*2, kcutoffm, kcutoffm*.5
abp1      butterbp  abp, kcutoffm, kcutoffm*.5
abp2      butterbp  abp1, kcutoffm, kcutoffm*.5
abp3      butterbp  abp2, kcutoffm, kcutoffm*.5
amix      =         alowp3+(abp3*kreson)
abal      balance   amix, a5
a2        linenr    abal, .01, .4, .5
          outs      a2/21845, a2/21845

          endin

          instr     3        ; Synth With 2 VCO's, 2 LFO's And Ringmod. Created by Cook. MIDIfied by Ignacio Longo on 04/09/02.

icps      =         cpsmidinn(p4)
iamp      =         10000*p5/127

kringm    init      0.0551181 ; controller 72, 0 to 7
kresom    init      20       ; controller 71, 20 to 150
kcutoffm  init      5000     ; controller 74, 30 to 5000
kcpsm     init      0        ; controller 73, 0 to 30
krev      init      0        ; controller 1, 0 to 127
klevel    init      127      ; controller 7, 0 to 127
avco1     vco       klevel*2, icps+kcpsm, 1, 1, 3, 1
avco2     vco       klevel*2, icps+kcpsm, 1, 4, 4, 1
aring     =         avco1*avco2/32767
amix      =         (avco1 + avco2)*(1-kringm) + aring*kringm
avcf      rezzy     amix, kcutoffm, kresom
amix1     balance   avcf, avco2
a2        linenr    amix1, .01, .2, .1
          outs      a2/21845, a2/21845

          if (krev>=1) kgoto Rev
          if (krev==0) kgoto Cont

Rev:
garvb     =         garvb+(amix*0.3)
          kgoto Cont

Cont:

          endin

          instr     109

arvb      nreverb   garvb, 6, 0.1
          outs      arvb/21845, arvb/21845
garvb     =         0

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1  ; Sine
f 2 0 4096 7 0 1024 1 2048 -1 1024 0  ; Triangle
f 3 0 1024 7 1 512 1 0 -1 512 -1  ; Square
f 4 0 4096 -7 0 1024 .5 2048 -.5 1024 0  ; Half Level Tri for Shallow PWM
f 5 0 4096 10 1 .007127 8.5829 4.129 11.045 1.001 .0011 .2 .001 1.9 3.4 9.238 .0647 .00923 .00923
    .0012 .2393 .28  ; randomly assigned harmonics
f 6 0 8 -2 100 200 400 800 400 200 100 800

i 109 0 40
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
</CsScore>
</CsoundSynthesizer>
