<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-noise-follows-drums.csd: Noise Follows a Drum Loop
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
a1        soundin   "dl_break1.aif"
          outall    a1*.85
          endin

          instr     2
; Follow the WAV file.
as        soundin   "dl_break1.aif"
af        follow2   as, 0.01, 0.1
; Use a noise waveform.
ar        rand      44100
; Have it use the amplitude of the followed WAV file.
a1        balance   ar, af
          outall    a1*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 3
; Play Instrument #2 for two seconds.
i 2 4 3
e
</CsScore>
</CsoundSynthesizer>
