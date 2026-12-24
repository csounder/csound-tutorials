<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-rndinvert-modern.csd: Cycles Turned Over by Chance
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                        // Random wavecycle invert
  setksmps 1

  levl:i = p4                  // Output level
  inv:i = p5 * 2 - 1           // % Inverted

  ain:a = soundin("perotin.aif")

  kin:k = downsamp(ain)        // Convert input to kr
  krand:k = rand:k(1)          // Generate random signal
  zero:k = trigger(kin, 0, 0)  // Detect zero crossings
  if zero == 0 goto output     // Do nothing if not zero
  if krand + inv < 0 goto invert // Goto invert if random < 0
  ainvert:a = a(1)             // Don't invert wavecycle
  goto output
invert:
  ainvert = -1                 // Invert wavecycle
output:
  outall ain * ainvert * levl  // Output, invert and level

endin
</CsInstruments>
<CsScore>
// Invert: 0=0% 1=100% (50% is maximum effect)

//  Strt Leng Levl Invert
i 1 0.00 1.47 1.00 0.50
e
</CsScore>
</CsoundSynthesizer>
