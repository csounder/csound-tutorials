<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-sc-phasor.csd: A Phasor with a Reset
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
krate     linseg    1, p3, 40
ktrig     metro     krate
kx        sc_phasor ktrig, krate/kr, 0, 1
asine     oscili    0.2, kx*500+500
          outch     1, asine
          endin

          instr     2
krate     linseg    1, p3, 40
atrig     =         mpulse(1, 1/krate)
ax        sc_phasor atrig, krate/sr, 0, 1
asine     oscili    0.2, ax*500+500
          outch     2, asine
          endin
</CsInstruments>
<CsScore>
i 1 0 20
i 2 0 20
</CsScore>
</CsoundSynthesizer>
