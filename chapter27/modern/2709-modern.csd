<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2709-modern.csd: LPC Speech Resynthesis
// Magdalena Klapper. From The Csound Book, chapter 27. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine

instr 2709                                   // LPC resynthesizer
  time:k = line(0, p3, p6)
  residue:k, rms:k, error:k, pitch:k lpread time, p7
  pulses:a = buzz(rms, pitch, int(sr / 2 / pitch), Sine)
  noise:a = rand:a(pitch)
  sound:a = soundin:a(p8) * 32768
  source:a = pulses
  if (p5 > 0) then                           // 1: the soundfile
    source = sound
  elseif (p5 < 0 || error > 0.3) then        // -1, or a frame that has no pitch: noise
    source = noise
  endif
  outall(lpreson(source) * p4 / 32768)
endin
</CsInstruments>
<CsScore>
// PULSES (2709)
//ins   strt  dur  gain   source  srcdur  analysis    sound
i 2709  0     .27  .31    0       .27     "a3_1.lpc"  "a3.aif"

// NOISE (2710)
//ins   strt  dur  gain   source  srcdur  analysis    sound
i 2709  0.67  .28  1.9    -1      .27     "a3_1.lpc"  "a3.aif"

// THE SOUNDFILE ITSELF (2711)
//ins   strt  dur  gain   source  srcdur  analysis    sound
i 2709  1.35  .27  .0053  1       .27     "a3_1.lpc"  "a3.aif"

// PULSES, WITH THE SECOND ANALYSIS (2712)
//ins   strt  dur  gain   source  srcdur  analysis    sound
i 2709  2.02  .27  .32    0       .27     "a3_2.lpc"  "a3.aif"

// TEN TIMES AS LONG (2713)
//ins   strt  dur  gain   source  srcdur  analysis    sound
i 2709  2.69  2.7  .3     0       .27     "a3_1.lpc"  "a3.aif"

// HALF AS LONG (2714)
//ins   strt  dur  gain   source  srcdur  analysis    sound
i 2709  5.79  .12  .31    0       .27     "a3_1.lpc"  "a3.aif"

// TWICE AS LONG (2715)
//ins   strt  dur  gain   source  srcdur  analysis    sound
i 2709  6.31  .55  .31    0       .27     "a3_1.lpc"  "a3.aif"
</CsScore>
</CsoundSynthesizer>
