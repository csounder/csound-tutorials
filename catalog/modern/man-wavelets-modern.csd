<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-wavelets-modern.csd: Take a Voice Apart with Wavelets
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4, -2, -0.1294095226, 0.2241438680, 0.8365163037, 0.4829629131)
Tab2@global:i = ftgen(2, 0, 0, -23, "sym10.txt")
Tab3@global:i = ftgen(3, 0, 16384, "wave", 1, 14, 0)
Tab4@global:i = ftgen(4, 0, 16384, "wave", 2, 1, 0)
Tab5@global:i = ftgen(5, 0, 16384, "wave", 2, 7, 0)
Tab6@global:i = ftgen(6, 0, 16384, "wave", 2, 6, 0)
Tab7@global:i = ftgen(7, 0, 16, "wave", 1, 0, -1)  // db2 scaling function for 1st iteration
Tab8@global:i = ftgen(8, 0, 16, "wave", 1, 1, -1)  // db2 wavelet function for 1st iteration
Tab9@global:i = ftgen(9, 0, 32, "wave", 1, 0, -1)  // db2 scaling function for 2nd iteration
Tab10@global:i = ftgen(10, 0, 32, "wave", 1, 1, -1)  // db2 wavelet function for 2nd iteration

zakinit 3, 1

instr 1        // wavelet synth instrument
  amp:i = p4   // scaling factor of wavelets
  freq:i = p5  // frequency of wavelets
  itab:i = p6  // selected wavelet function
  num:i = p7   // number of wavelets to be created
  a1:a = osciln(p4, p5, p6, p7)
  outall a1 * 0.85
endin

instr 2        // wavelet analysis intrument
  a1:a = soundin("fox.wav")
  // Decomposition Structure:
  // 1 level  2 level
  // HP->ah1
  // a1->|        HP(up2)->ah2
  // LP->al1->|
  // LP(up2)->al2
  ain:a = a1 * 0.5 // attenuate input signal
  // since wavelet coefficients
  // could reach big values
  ah1:a = dconv:a(ain, ftlen(8), 8)
  al1:a = dconv:a(ain, ftlen(7), 7)
  ah2:a = dconv:a(al1, ftlen(10), 10)
  al2:a = dconv:a(al1, ftlen(9), 9)

  zaw ah1, 0
  zaw al1, 1
  zaw ah2, 2
  zaw al2, 3

  aout:a = zar(p4)
  outall aout * 0.85
  zacl 0, 3
endin
</CsInstruments>
<CsScore>
// First of all, we need several FIR filters which are capable
// to produce wavelet families.
// One can input filter coefficients manualy using GEN02
// or read them from text file.
// Most of compact-supported wavelet coefficients can be obtained from
// Wavelet Browser by PyWavelets wavelets.pybytes.com
// You can select family and order of filter
// then copy desired coefficients into txt file.
// Notice that for correct interpretation of results you should use
// coeffs of Decomposition low-pass filter.

// Daubechies 2
// Symlet 10

// Now we want to produce some wavelet granules.
// They can be used in wavelet synthesis etc.
// Tables of large sizes should produce smoother wavelets.
// We take array of filter coefficients from ftable 1
// and deconvolve it until output length of 16384.
// The order of filters through the deconvolution process
// is given by 14 which is 1110 in binary.
// So the first filter is LP ('0') and others are HP ('1').
// The main purpose of using wavelets is wavelet transform.
// It is not that easy to perform a classic DWT in Csound since downsampling
// of audio signal is needed at each step of wavelet decomposition.
// Anyway, using GENwave it is possible to create a number of upsampled
// wavelets and perform a so-called undecimated wavelet transform
// aka stationary wavelet transform (and it is even better).
// So we need some upsampled childs of mother wavelet.

// Let's hear how some wavelets could sound..
//    amp frq wave  times
i 1 0   1 0.6 15 3 8
i 1 0.5 . 0.9 20 4 5
i 1 0.9 . 0.7 8  5 .
i 1 1.1 . 0.4 30 6 9

// Now try to decompose input file using wavelets
i 2 2 4 1  // approximation 1st level
i 2 5 . 2  // details 2nd level
</CsScore>
</CsoundSynthesizer>
