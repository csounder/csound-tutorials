<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1908.csd: The Lorenz Attractor
; Hans Mikelson. From The Csound Book, chapter 19. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1908
          setksmps  1
ax        init      p5                          ; LORENZ ATTRACTOR
ay        init      p6
az        init      p7
as        init      p8
ar        init      p9
ab        init      p10
ah        init      p11
ipanl     init      p12
ipanr     init      1-ipanl

kampenv   linseg    0, .01, p4, p3-.02, p4, .01, 0
; ONE STEP EVERY TEN SAMPLES, AS ON THE CD-ROM (ksmps = 10)
          if (timeinstk()-1) % 10 != 0 kgoto play
axnew     =         ax+ah*as*(ay-ax)
aynew     =         ay+ah*(-ax*az+ar*ax-ay)
aznew     =         az+ah*(ax*ay-ab*az)
ax        =         axnew
ay        =         aynew
az        =         aznew
play:
          outch     1, ax*kampenv*ipanl, 2, ay*kampenv*ipanr
          endin
</CsInstruments>
<CsScore>
t 0 400
; ins   strt  dur  amp      x   y   z   s   r   b     h     pan
i 1908  0     1    0.01125  .6  .6  .6  30  21  2.52  .002  0
i 1908  +     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    0.027    .6  .6  .6  30  21  2.30  .012  1
i 1908  14    1    0.018    .6  .6  .6  30  21  2.00  .012  1
i 1908  +     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    0.045    .6  .6  .6  30  21  2.30  .002  0
</CsScore>
</CsoundSynthesizer>
