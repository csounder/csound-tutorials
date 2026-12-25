<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smd-mincer-shuffle-modern.csd: Time in Random Pieces
// Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Modern (Csound 7) style.
// From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gifn@global:i = ftgen(0, 0, 10 * sr, 7, 0, 0, 0)
instr 1
  sig:a = diskin2:a("fox.wav", 1, 0, 1)  // diskin2:a("fox.wav",1,0,1)
  ftd:i = ftlen(gifn) / sr
  arp:a = line:a(0, ftd * p3, p3)
  tablew(sig, arp, gifn, 1, 0, 1)
  kt:k = timeinsts:k() % ftd
  pos:a = randi(0, 2)
  outall (mincer(pos + kt, 1, 1, gifn, 1)) * 0.78
endin

instr 2
  sig:a = diskin2:a("fox.wav", 1, 0, 1)  // diskin2:a("fox.wav",1,0,1)
  ftd:i = ftlen(gifn) / sr
  arp:a = line:a(0, ftd * p3, p3)
  tablew(sig, arp, gifn, 1, 0, 1)
  outall (temposcal(0.5, 1, 1, gifn, 1)) * 0.78
endin
</CsInstruments>
<CsScore>
i 1 0  11
i 2 11 11
e
</CsScore>
</CsoundSynthesizer>
