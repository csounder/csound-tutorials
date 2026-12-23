<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2305.csd: A Stereo Reverb
; Eric Lyon. From The Csound Book, chapter 23. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gadrysig  init      0  ; INITIALIZE GLOBAL VARIABLE

          instr     2303
iwetamt   =         p4
idryamt   =         1-p4
kenv      linseg    0.57, .1, 0.03, p3-.1, 0
anoise    randi     kenv, sr/2, .5
gadrysig  =         gadrysig + anoise*iwetamt
          outall    anoise*idryamt
          endin

          instr     2305
irevtime  =         p4
adelayline delayr    0.2
amtap1    deltap    0.0430
amtap2    deltap    0.0320
amtap3    deltap    0.1458
amtap4    deltap    0.1423
amtap5    deltap    0.0103
amtap6    deltap    0.0239
amtap7    deltap    0.0446
amtap8    deltap    0.1035
amtap9    deltap    0.1067
amtap10   deltap    0.0087
amtap11   deltap    0.0837
amtap12   deltap    0.1676
          delayw    gadrysig
adiffleft =         amtap1+amtap2+amtap3+amtap4+amtap5+amtap6
adiffright =         amtap7+amtap8+amtap9+amtap10+amtap11+amtap12
arevleft  reverb    adiffleft, irevtime
arevright reverb    adiffright, irevtime
          outch     1, arevleft/6, 2, arevright/6
gadrysig  =         0
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur  wet
i 2303  0     .2   .6
i 2303  2     .2   .5
i 2303  4     .2   .4
i 2303  6     .2   .3
; ins   strt  dur  rt60
i 2305  0     10   2.2
</CsScore>
</CsoundSynthesizer>
