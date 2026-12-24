<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-scansmap-modern.csd: Push One Point of the String
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, -7, 0, 28, 0, 2, 1, 2, 0, 96, 0)  // a pluck that is 10 points wide on the surface
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)  // Masses
Tab3@global:i = ftgen(3, 0, 16384, -23, "string-128.matrxB")  // Spring matrix
Tab4@global:i = ftgen(4, 0, 128, -7, 1, 128, 1)  // uniform initial centering
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)  // uniform damping
Tab6@global:i = ftgen(6, 0, 128, -7, .01, 128, .01)  // uniform initial velocity
Tab7@global:i = ftgen(7, 0, 128, -7, 1, 128, 128)  // trajectory

// by Menno Knevel - 2024
// listen carefully: changes are subtle as only one node of the 128 is replaced each time!

instr 1                             // replace 2 nodes- first 5 then 89

  a0:a init 0
  rate:i = 0.002                    // rather fast scanning rate
  // scanu2 init, irate, ifndisplace, ifnmass, ifnmatrix, ifncentr, ifndamp, kmass,
  scanu2 1, rate, 6, 2, 3, 4, 5, 2, 9, 0.01, 0.01, 0.1, 0.9, 0, 0, a0, 0, 1
  // kmtrxstiff, kcentr, kdamp, ileft, iright, kpos, kdisplace, ain, idisp, id
  pos:k, vel:k scanmap 1, 1, 1, p4  // just read what is going on with node
  scansmap p5, p6, 1, 1, 1, p4      // set new parameters for this node

  a1:a = scans(ampdb(87), cpspch(7.00), 7, 1)
  a1 = butlp(a1, 1500)              // low pass filter
  sig:a = dcblock(a1)
  outs sig * 0.00002, sig * 0.00002

endin
</CsInstruments>
<CsScore>
i 1 0.0  5 5  0 0
i 1 5.0  5 89 0 0
i 1 11.0 5 5  0 1
i 1 16.0 5 89 0 1
i 1 22.0 5 5  1 0
i 1 27.0 5 89 1 0
i 1 33.0 5 5  1 1
i 1 38.0 5 89 1 1
e
</CsScore>
</CsoundSynthesizer>
