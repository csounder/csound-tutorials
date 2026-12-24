<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-space-modern.csd: A Voice Flies Past
// Michael Pocino. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// a fairly basic 2d spatialization model, which will simulate the doppler effect
// and attenuation of direct and reverberated sound due to distance.
// it will also simulate itd and iid.

// kr needS TO BE HIGH IF THE SOUND IS GOING TO GET CLOSE TO THE LISTENER
// right now it can get a little closer than one meter before the delay gets
// unhappy

instr 1

  // stuff to configure for different environments

  rvt:i = 2.0               // reverb time of this room (s)
  rvl:i = 0.2               // reverb level at reference point (1 m)
  maxdist:i = 100.0         // maximum distance of source (m)

  // physical constants...

  maxdel:i = maxdist / 343  // maximum delay time (samples)

  // a test path and input sound
  dist:a = linseg:a(30, 3, 2, 6, 2, 3, 60)
  theta:a = linseg:a(0, 3, 1, 6, 10, 3, 11)
  sound1:a = buzz(10000, 220, 5, 1)
  sound:a = soundin("speech1.aiff")

  distdel:a = dist / 343

  // set maximum delay
  spam:a delayr maxdel

  // delay input to reverb so it doesn't get there before direct sound
  direct:a = deltapi(distdel)

  // delay due to distance plus interaural delay due to angle for each ear
  left:a = deltapi(distdel - 0.1 * sin(theta) / 343)
  right:a = deltapi(distdel + 0.1 * sin(theta) / 343)

  // scale delay input according to distance
  delayw sound / dist

  // reverberated sound doesn't attenuate as fast so correct for it
  revb:a = reverb(direct * sqrt(dist) * rvl, rvt)

  // scale amplitude for each ear due to angle of source, plus reverb everywhere
  leftout:a = left * (1 + sin(theta)) / 2 + revb
  rightout:a = right * (1 - sin(theta)) / 2 + revb

  outs (leftout) * 4.6, (rightout) * 4.6

endin
</CsInstruments>
<CsScore>
i 1 0 12

e
</CsScore>
</CsoundSynthesizer>
