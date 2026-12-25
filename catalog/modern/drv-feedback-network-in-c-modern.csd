<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-feedback-network-in-c-modern.csd: A Network That Tunes Its Delays
// Eduardo Moguillansky. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode fdn, a, akkkkkjjjjj
  // ; kgain: 0-1, kdelaytime: 0.002-0.5
  // ; kcutoff: cutoff of lowpass filter at output of delay line
  // ; kfreq: frequency of random noise
  // ; pitchmod: amplitude of random noise (0-10)
  // ; tapmix: 0=only feedback, 1=only delay
  // ; delratio: a multiplier to the delays
  // ; delmin: minimum delay
  // ; delmax: maximum delay
  // ; cutoffdev: deviation of the cutoff, as a ratio, for each feedback loop
  ain:a, kgain:k, delaytime:k, cutoff:k, freq:k, pitchmod:k, i_tapmix:i, i_delratio:i, i_delmin:i, i_delmax:i, i_cutoffdev:i xin
  tapmix:i = i_tapmix >= 0 ? i_tapmix : 0.2
  filtgain:i = 1 - tapmix
  tapgain:i = tapmix
  delratio:i = (i_delratio >= 0 ? i_delratio : 1)
  delmin:i = (i_delmin >= 0 ? i_delmin : 0.0663) * delratio
  delmax:i = (i_delmax >= 0 ? i_delmax : 0.0971) * delratio
  idel1:i = delmin
  idel2:i = delmin + (delmax - delmin) * 0.34
  idel3:i = delmin + (delmax - delmin) * 0.55
  idel4:i = delmax
  cutoffdev:i = i_cutoffdev >= 0 ? i_cutoffdev : 0.2
  filt1:a, filt2:a, filt3:a, filt4:a init 0
  kgain *= 0.70710678117

  k1:k = randi:k(0.001, 3.1 * freq, 0.06)
  k2:k = randi:k(0.0011, 3.5 * freq, 0.9)
  k3:k = randi:k(0.0017, 1.11 * freq, 0.7)
  k4:k = randi:k(0.0006, 3.973 * freq, 0.3)

  tap:a = multitap(ain, 0.00043, 0.0615, 0.00268, 0.0298, 0.00485, 0.0572, 0.00595, 0.0708, 0.00741, 0.0797, 0.0142, 0.134, 0.0217, 0.181, 0.0272, 0.192, 0.0379, 0.346, 0.0841, 0.504)
  dum1:a delayr 0.5
  adel1:a = deltapi(idel1 * delaytime + k1 * pitchmod)
  delayw ain + filt2 + filt3

  dum2:a delayr 0.5
  adel2:a = deltapi(idel2 * delaytime + k2 * pitchmod)
  delayw ain - filt1 - filt4

  dum3:a delayr 0.5
  adel3:a = deltapi(idel3 * delaytime + k3 * pitchmod)
  delayw ain + filt1 - filt4

  dum4:a delayr 0.5
  adel4:a = deltapi(idel4 * delaytime + k4 * pitchmod)
  delayw ain + filt2 - filt3

  filt1 = tone(adel1 * kgain, cutoff * (1 - cutoffdev * 0.5))
  filt2 = tone(adel2 * kgain, cutoff * (1 - cutoffdev * 0.167))
  filt3 = tone(adel3 * kgain, cutoff * (1 + cutoffdev * 0.167))
  filt4 = tone(adel4 * kgain, cutoff * (1 + cutoffdev * 0.5))

  filt:a = sum(filt1, filt2, filt3, filt4) * 0.70710678117
  aout:a = ntrpol:a(filt, tap, tapmix)
  xout aout
endop

instr 1
  ain:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  trig:k = metro(15)
  amp:k = max_k(ain, trig, 1)
  amp2:k = pow(amp, 0.5)
  pitchvar:k = port(scale(amp2, 0.45, 0.1), 0.005)
  kcutoff:k = port(scale(amp2, 12000, 4000), 0.005)

  // ; kpitchvar = 0.5
  freq:k = port(scale(amp2, 0.7, 0.1), 0.01)
  tapmix:i = 0.3
  delratio:i = 1
  delmin:i = 0.06
  delmax:i = 0.09
  icutoff:i = 0.5
  afx:a = fdn(ain, 0.96, 0.15, kcutoff, freq, pitchvar, tapmix, delratio, delmin, delmax, icutoff)
  // afx butterhp afx, 120
  afx = atone(afx, 60)

  // ain, kgain, kdelaytime, kcutoff, kfreq, kpitchmod, i_tapmix, i_delratio, i_delmin, i_delmax, i_cutoffdev xin
  // afx = ain
  afx = compress(afx, afx, -90, 80, 86, 50, 0.003, 0.05, 0.01)
  aout:a = ntrpol:a(ain, afx, 1)
  outch 1, aout, 2, aout
endin
</CsInstruments>
<CsScore>
i 1 0 22
e
</CsScore>
</CsoundSynthesizer>
