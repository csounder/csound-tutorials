<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-mac-modern.csd: Four Bands, Four Volumes
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4, -2, 150, 300, 600, 5000)
Tab2@global:i = ftgen(2, 0, 4, -2, 75, 500, 1000, 10000)
Tab3@global:i = ftgen(3, 0, 4, -2, 200, 700, 1500, 3000)

instr 1                         // 4 band equalizer

  low:k = p4                    // low gain1
  klmid:k = p5                  // low gain2
  kmidh:k = p6                  // high gain1
  khigh:k = p7                  // high gain2
  ifn:i = p8                    // table

  lc1:i = table:i(0, ifn)       // low freqency range
  lc2:i = table:i(1, ifn)       // low-mid
  hc1:i = table:i(2, ifn)       // mid-high
  hc2:i = table:i(3, ifn)       // high

  sig:a = diskin2:a("fox.wav", 1)
  low1:a = butterlp(sig, lc1)   // lowpass 1
  almid:a = butterlp(sig, lc2)  // lowpass 2
  amidh:a = butterhp(sig, hc1)  // highpass 1
  ahigh:a = butterhp(sig, hc2)  // highpass 2
  aout:a = mac(low, low1, klmid, almid, kmidh, amidh, khigh, ahigh)
  outs aout * 0.43, aout * 0.43

endin
</CsInstruments>
<CsScore>
// low lowmid midhigh high table
i 1 0 2.8 2 1 1 1 1
i 1 3 2.8 2 3 1 1 2
i 1 6 2.8 2 1 2 3 3
e
</CsScore>
</CsoundSynthesizer>
