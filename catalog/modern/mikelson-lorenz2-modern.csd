<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-lorenz2-modern.csd: Lorenz Attractor, Changing on the Way
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

instr 1

  // lorenz equations system at a-rate with all parameters time-variable

  ipi:i = 6.283184
  mix:a init 0

  // p4 p5 i p6 = initial values for control parameters
  // p7 = time differential (not less than 0.02 - may be improved using Runge-Kutta
  // integration methode but it is very time consuming )
  // p8 amplitude
  // p9 zoom factor (a kind of temporal window applied to trajectories, values of
  // aprox. 5 are equivalent-almost- to downing p7 at the price of
  // a bit slowing down computing time...)
  // p10 p11 p12 = deviation value for p6 p7 p8
  // (It is implemented with a simple line statement, but
  // improving it is straightforward)

  contzoom:k init 0
  zoom:k init p9

  prof:i = p8
  idt:i = p7

  // newton integration methode

  adx:a init 0   // diferentials
  ady:a init 0
  adz:a init 0
  ax:a init 0.6  // values
  ay:a init 0.6
  az:a init 0.6

  // aa, ab AND ac HOLDS FOR THE VALUES OF CONTROL PARAMETERS

  aa:a = line:a(p4, p3, p4 + p10)
  ab:a = line:a(p5, p3, p5 + p11)
  ac:a = line:a(p6, p3, p6 + p12)

  aa init p4
  ab init p5
  ac init p6

loop1:
  adx = aa * (ay - ax)
  ady = ax * (ab - az) - ay
  adz = ax * ay - ac * az
  ax = ax + (idt * adx)
  ay = ay + (idt * ady)
  az = az + (idt * adz)

  contzoom = contzoom + 1

  if contzoom >= zoom kgoto sortida
  if contzoom != zoom kgoto loop1

sortida:
  mix = ax * prof

  outall mix

  contzoom = 0

endin
</CsInstruments>
<CsScore>
//istart idur A1 B1 C1 Time  (dT) Amplitude KZoom A2 B2 C2
i 1      0    .5 22 28 2.667 .01  .0183     3     5  0  0
s
i 1 0 3 26 28 2.667 .01 .0183 4 0 10 0
</CsScore>
</CsoundSynthesizer>
