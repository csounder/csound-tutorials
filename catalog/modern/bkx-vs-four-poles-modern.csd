<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-four-poles-modern.csd: Virtual Sound: Four Band-Pass Filters
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// 4poles.orc

instr 1
  amp:i = p4                        // sine wave amplitude
  // parameters of filter 1
  filt1:i = p6                      // center frequency in Hz
  bw1:i = p7                        // bandwidth in Hz
  amp1:i = p8                       // formant amplitude
  // parameters of filter 2
  filt2:i = p9                      // center frequency in Hz
  bw2:i = p10                       // bandwidth in Hz
  amp2:i = p11                      // formant amplitude
  // parameters of filter 3
  filt3:i = p12                     // center frequency in Hz
  bw3:i = p13                       // bandwidth in Hz
  amp3:i = p14                      // formant amplitude
  // parameters of filter 3
  filt4:i = p15                     // center frequency in Hz
  bw4:i = p16                       // bandwidth in Hz
  amp4:i = p17                      // formant amplitude
  // control signal for the frequency sweep
  frq:k = line:k(10, p3, 10000)
  // sine wave generation
  a1:a = oscili:a(amp, frq, 1)
  // filtering :
  af1:a = butterbp(a1, filt1, bw1)  // filter 1
  af2:a = butterbp(a1, filt2, bw2)  // filter 2
  af3:a = butterbp(a1, filt3, bw3)  // filter 3
  af4:a = butterbp(a1, filt4, bw4)  // filter 4
  // sum of the 4 filtered signals
  aout:a = af1 * amp1 + af2 * amp2 + af3 * amp3 + af4 * amp4
  outall aout
endin
</CsInstruments>
<CsScore>
// 4poles.sco
//                fc1  lb1 amp1 fc2 lb2 amp2  fc3 lb3 amp3 fc4  lb4 amp4
i 1 0 10 .534 0 400 200 1 900 300 .5 1500 200 1.5 3000 400 1
</CsScore>
</CsoundSynthesizer>
