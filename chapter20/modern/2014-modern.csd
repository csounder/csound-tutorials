<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2014-modern.csd: A Voice Scrambler and Descrambler
// R. Erik Spjut. From The Csound Book, chapter 20. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 16384, 10, 1)  // sine
Lowpass@global:i = ftgen(2, 0, 128, 1, "sharp_8k_lowpass.aif", 0, 0, 0)  // impulse response of a sharp 8 kHz lowpass

line@global:a = init(0)                      // the phone line

// a sharp lowpass at 8 kHz, with a gentle one before it
opcode sharp(in:a):(a)
  xout(ftconv:a(tone(in, 10000), Lowpass, 128))
endop

instr 2013                                   // phone voice scrambler
  voice:a = sharp(soundin:a("Hamlet.aif"))
  scrambled:a = sharp(voice * oscil:a(1, 8000, Sine))
  line = scrambled * 0.27
endin

instr 2014                                   // phone voice descrambler
  voice:a = sharp(line * oscil:a(1, 8000, Sine))
  outall(voice * 0.72)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 2013  0     24
//ins   strt  dur
i 2014  0     24
</CsScore>
</CsoundSynthesizer>
