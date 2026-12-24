<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-fm-string-keys-modern.csd: FM String on the Keys
// Bill Schottstaedt. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// schottstaedt FM string instrument from dodge
// p4 = amp p5 = pch p6 = rise p7 = dec p8 = vibdel p9 = vibwth p10 = vibrte

instr 1

  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc, 0, 0.2, 0.01)

  // iamp          =         p4
  amp:i = 15000
  // ifc           =         cpspch(p5)                    ;S = fc +- ifm1 +- kfm2 +- lfm3
  ifc:i = cpspch(5.00)
  fm1:i = ifc
  fm2:i = ifc * 3
  fm3:i = ifc * 4
  ndx1:i = 7.5 / log(ifc)               // range from ca 2 to 1
  ndx2:i = 15 / sqrt(ifc)               // range from ca 2.6 to .5
  ndx3:i = 1.25 / sqrt(ifc)             // range from ca .2 to .038
  vib:k init 0

  // timout   0,p8,transient                ;DELAYS VIBRATO FOR P8 SECONDS
  timout 0, 0.75, transient
  // kvbctl        linen     1,.5,p3-p8,.1                 ;VIBRATO CONTROL ENVELOPE
  vbctl:k = linen:k(1, 0.5, 2 - 0.75, 0.1)
  krnd:k = randi:k(0.0075, 15)          // random deviation in vib width
  // kvib          oscili    kvbctl*p9+krnd,p10*kvbctl,1   ;VIBRATO GENERATOR
  vib = oscili:k(vbctl * 0.03 + krnd, 5.5 * vbctl, 1)

transient:
  // timout   .2,p3,resume                ;EXECUTE FOR .2 SECS ONLY
  timout 0.2, 2, resume

  trans:k = linseg:k(1, 0.2, 0, 1, 0)   // transient envelope
  anoise:a = randi:a(trans, 0.2 * ifc)  // noise...
  // attack        oscil     anoise,2000,1                 ;...CENTERED AROUND 2KHZ
  ttack:a = oscil:a(anoise, note, 1)

resume:
  // amod1         oscili    ifm1*(indx1+ktrans),ifm1,1
  mod1:a = oscili:a(fm1 * (ndx1 + trans), note, 1)
  // amod2         oscili    ifm2*(indx2+ktrans),ifm2,1
  mod2:a = oscili:a(fm2 * (ndx2 + trans), note * 3, 1)
  // amod3         oscili    ifm3*(indx3+ktrans),ifm3,1
  mod3:a = oscili:a(fm3 * (ndx3 + trans), note * 4, 1)
  // asig          oscili    iamp,(ifc+amod1+amod2+amod3)*(1+kvib),1
  sig:a = oscili:a(amp, (mod1 + mod2 + mod3) * (1 + vib), 1)
  // asig          linen     asig+attack,p6,p3,p7
  sig = linen:a(sig + ttack, 0.2, 2, 0.2)

  // out      asig
  outs (sig * gate) / 218453, (sig * gate) / 218453

endin
</CsInstruments>
<CsScore>
// TEST SCORE FOR SCHOTTSTAEDT STRING

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
