<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3004-modern.csd: Clicky Filter Sweep
// Kim Cascone. From The Csound Book, CD-ROM chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Click@global:i = ftgen(2, 0, 512, 5, 4096, 512, 1)  // EXPONENTIAL DECAY
Decay@global:i = ftgen(8, 0, 512, 5, 256, 512, 1)  // EXPONENTIAL DECAY
ADSR@global:i  = ftgen(10, 0, 512, 7, 0, 50, 1, 50, .5, 300, .5, 112, 0)  // ADSR

grvbsig@global:a init 0             // to the reverb
gsig@global:a init 0                // to the delay

instr 6                             // clicky filter sweep
  clk:a = p3 * 4.3                  // this is the frq for the filter and ADSR
  pls:a = oscil:a(7000 / 4096, clk, 2) // this generates a small spike shaped like a exp env F2
  abp:a = butterbp(pls, 2500, 200)  // this filters the spike so its more clicky sounding
  abp = abp * 3                     // this boosts the level of the filter out
  anoise:a = oscil:a(abp, clk, 8)   // this gives the filtered signal the same env as the waveform
  swp:k = line:k(1800, p3, 180)     // this controls the reson filter::strt frq=1800, end frq=180
  filt:a = reson(anoise, swp, 20)   // reson creates a filter sweep
  filt2:a = oscil:a(filt, 1 / p3, 10) // this envelopes the filter output
  kpan:k = line:k(0, p3 * 0.8, 1)   // this is used for the panning of the output
  filt2 = filt2 * 0.05              // this scales the output of the filter
  outch 1, filt2 * kpan, 2, filt2 * (1 - kpan)
  grvbsig = grvbsig + (filt2 * 0.02)
  gsig = gsig + (filt2 * 0.6)
endin

instr 98                            // global delay
  a1:a = delay(gsig, p4)            // delay=1.25
  a2:a = delay(gsig, p4 * 2)        // delay=2.50
  outch 1, a1, 2, a2
  gsig = 0
endin

instr 99                            // global reverb
  a1:a = reverb2(grvbsig, p4, p5)
  outch 1, a1, 2, a1
  grvbsig = 0
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 6    0     3.5
i 6    8     5
//ins  strt  dur  time
i 98   0     15   .66
//ins  strt  dur  time  hfdiff
i 99   0     17   6     .2
</CsScore>
</CsoundSynthesizer>
