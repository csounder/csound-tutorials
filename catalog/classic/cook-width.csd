<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-width.csd: Stereo Width
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1   ; Stereo Width Expander.

ilevl     =         p4  ; Output level
iwidth    =         p5  ; Stereo width: -1=Mono 0=Normal +1=Wide
ifreq     =         p6  ; Bass cut frequency

a1, a2    soundin   "beat1.aif"

ahp1      atone     a1, ifreq
ahp2      atone     a2, ifreq
aout1     =         (iwidth >= 0 ? a1 - ahp2*iwidth : (a1 - a2*iwidth)/(1 - iwidth))
aout2     =         (iwidth >= 0 ? a2 - ahp1*iwidth : (a2 - a1*iwidth)/(1 - iwidth))
          outs1     aout1*ilevl
          outs2     aout2*ilevl

          endin
</CsInstruments>
<CsScore>
;   Strt Leng Levl Width Freq
i 1 0.00 1.50 1.00 -1.00 100  ; Mono
i 1 2.00 .    .    -0.50 .  ; Narrow
i 1 4.00 .    .    0.00  .  ; Normal stereo
i 1 6.00 .    .    0.50  .  ; Wide
i 1 8.00 .    .    1.00  .  ; Very wide
e
</CsScore>
</CsoundSynthesizer>
