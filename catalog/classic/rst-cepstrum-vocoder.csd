<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-cepstrum-vocoder.csd: Vocoder with a Cepstrum
; Victor Lazzarini. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

a1        diskin    "fox.wav", 1, 0, 1

k1        expseg    p4, p3, p5
a2        vco2      1, 220+k1, 6
kfsig[]   init      1026
fsig      pvsanal   a1, 1024, 256, 1024, 1
fsig2     pvsanal   a2, 1024, 256, 1024, 1
kf        pvs2tab   kfsig, fsig

kFilt1    linseg    p6, p3, p7  ; FILTERING
kepsFilt1[] ceps      c2r(kfsig), kFilt1
kenv[]    cepsinv   kepsFilt1

fenv      tab2pvs   r2c(kenv)
fvoc      pvsfilter fsig2, fenv, 1
asig      pvsynth   fvoc

acomp     balance   asig, a1*0.5
          outall    acomp*.35
          endin
</CsInstruments>
<CsScore>
a 0 0 15

i 1 0 15 1 260 35 35

i 1 15 15 1 1 1 20
</CsScore>
</CsoundSynthesizer>
