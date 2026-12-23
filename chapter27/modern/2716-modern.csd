<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2716-modern.csd: LPC Resynthesis of Glass and a Gong
// Magdalena Klapper. From The Csound Book, chapter 27. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine

instr 2716                                   // LPC resynthesizer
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
// GLASS: PULSES (2716)
//ins   strt  dur  gain  source  srcdur  analysis       sound
i 2716  0     2.1  .28   0       2.1     "glass_1.lpc"  "glass.aif"

// GLASS: NOISE (2717)
//ins   strt  dur  gain  source  srcdur  analysis       sound
i 2716  2.5   2.1  .12   -1      2.1     "glass_1.lpc"  "glass.aif"

// GLASS: THE SOUNDFILE ITSELF (2718)
//ins   strt  dur  gain  source  srcdur  analysis       sound
i 2716  5     2.1  .014  1       2.1     "glass_1.lpc"  "glass.aif"

// GONG: PULSES (2719)
//ins   strt  dur  gain  source  srcdur  analysis       sound
i 2716  7.5   5.4  .93   0       5.4     "gong2_1.lpc"  "gong2.aif"

// GONG: NOISE (2720)
//ins   strt  dur  gain  source  srcdur  analysis       sound
i 2716  13.3  5.4  .33   -1      5.4     "gong2_1.lpc"  "gong2.aif"

// GONG: THE SOUNDFILE ITSELF (2721)
//ins   strt  dur  gain  source  srcdur  analysis       sound
i 2716  19.1  5.4  .045  1       5.4     "gong2_1.lpc"  "gong2.aif"
</CsScore>
</CsoundSynthesizer>
