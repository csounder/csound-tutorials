<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-pingpong-modern.csd: Ping-Pong Delay
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                            // Ping-Pong Delay

  levl:i = p4                      // Output level
  idelay:i = p5 / 1000             // Delay in ms
  freq:i = p6                      // Cutoff frequency
  ifdbk:i = p7                     // Feedback
  imode:i = p8                     // Mode: 0=Normal 1=Scaled
  i1st:i = p9                      // 1st Echo: 0=L 1=R
  mix1:i = p10                     // Mix: 0=Dry 1=PingPong
  mix2:i = 1 - mix1                // Inverse mix
  afdbk:a init 0                   // Initialize feedback

  ain:a = soundin("marimba.aif")

  del0:a = ain + afdbk             // Add feedback
  del1:a = delay(del0, idelay)     // 1st delay
  del1 = tone(del1, freq)          // Lowpass filter
  del1s:a = del1 * ifdbk           // Create scaled output
  del1 = (imode=0 ? del1 : del1s)  // Select normal or scaled
  del2:a = delay(del1, idelay)     // 2nd delay
  del2 = tone(del2, freq)          // Lowpass filter
  del2s:a = del2 * ifdbk           // Create scaled output
  del2 = (imode=0 ? del2 : del2s)  // Select normal or scaled
  afdbk = del2                     // Feedback 2nd delay
  del1 = (i1st=0 ? del1 : del2)    // Select 1st echo: L or R
  del2 = (i1st=0 ? del2 : del1)    // Select 1st echo: R or L
  outs1 (ain * mix1 + del1 * mix2) * levl // Level, mix and output
  outs2 (ain * mix1 + del2 * mix2) * levl // Level, mix and output

endin
</CsInstruments>
<CsScore>
// Mode: 0=Normal 1=1st echos decay
// 1st: 0=L 1=R
// Delay in ms
// Freq in Hz

//  Strt Leng Levl Delay Freq Fdbk Mode 1st Mix
i 1 0.00 4.00 1.00 750   7500 0.50 1    1   0.50
e
</CsScore>
</CsoundSynthesizer>
