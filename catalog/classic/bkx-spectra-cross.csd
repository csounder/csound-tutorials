<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-spectra-cross.csd: Brahms Becomes a Voice
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
asig1     soundin   "mu_brahms.aif"
; asig2  soundin "sp_hamlet.aif"
asig2     diskin2   "hamlet.aif", .85, 0, 1
fsig1     pvsanal   asig1, 1024, 256, 1024, 0
fsig2     pvsanal   asig2, 1024, 256, 1024, 0
; kcross line 1, p3, 0
kcross    linseg    0, p3/4, 1, p3/4, 1, p3/4, 0, p3/4, 0
; kcross randh 1, 3
; printk2 abs(kcross)
fcross    pvscross  fsig1, fsig2, 1-abs(kcross), abs(kcross)
across    pvsynth   fcross
          outs      across, across
          endin
</CsInstruments>
<CsScore>
i 1 0 20.1
</CsScore>
</CsoundSynthesizer>
