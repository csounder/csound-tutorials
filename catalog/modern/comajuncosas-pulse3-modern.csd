<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-pulse3-modern.csd: Pulse Width without Aliasing
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1                           // BANDLIMITED PWM CODED BY Josep M» Comajuncosas
  // note: you could further integrate the output
  // to get Triangle waves with pulse modulation

  amp:k init 1.59
  freq:k = line:k(100, p3, 200)
  rel:k = line:k(1, p3, 0)        // 0 to 1 (modulation index)

  pulse1:a = buzz(1, freq, sr / (2 * freq), 1) // no aliasing here! ;-)

  pulse:a delayr 1 / 50           // don«t try to use below 50 Hz <- a better idea?
  pulse2:a = deltapi(rel / freq)  // interpolating to get the proper phase
  delayw pulse1

  vpw:a = pulse1 - pulse2         // two inverted pulses at variable distance
  pwmdc:a = integ:a(vpw)          // integrating gives a square wave with wm
  pwm:a = atone(pwmdc, 1)         // remove DC offset caused by integ
  pwm = balance(pwm, pulse1)      // and restore original power

  outall amp * pwm                // look at its sonogram! it«s really nice!!
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
