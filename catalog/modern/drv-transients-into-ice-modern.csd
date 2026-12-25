<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-transients-into-ice-modern.csd: Attacks into Ice
// Øyvind Brandtsegg. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Transient detection udo

opcode TransientDetect(kin:k, response:i, tthresh:k, lowThresh:k, decThresh:k, kdoubleLimit:k):(k, k)

  inDel:k = delayk(kin, response / 1000)       // delay with response time for comparision of levels
  trig:k = ((kin > inDel + tthresh) ? 1 : 0)   // if current rms plus threshold is larger than previous rms, set trig signal to current rms
  lowGate:k = (kin < lowThresh ? 0 : 1)        // gate to remove transient of low level signals
  trig = trig * lowGate                        // activate gate on trig signal
  transLev:k init 0
  transLev = samphold:k(kin, 1 - trig)         // read amplitude at transient

  reGate:k init 1                              // retrigger gate, to limit transient double trig before signal has decayed (decThresh) from its local max
  trig = trig * reGate                         // activate gate
  maxAmp:k init -99999
  maxAmp = max:k(maxAmp, kin)                  // find local max amp
  kdiff:k = maxAmp - kin                       // how much the signal has decayed since its local max value
  reGate = limit:k(reGate - trig, 0, 1)        // mute when trig detected
  reGate = (kdiff > decThresh ? 1 : reGate)    // re-enable gate when signal has decayed sufficiently
  maxAmp = (reGate == 1 ? -99999 : maxAmp)     // reset max amp gauge

  // avoid closely spaced transient triggers (first trig priority)
  kdouble:k init 1
  trig = trig * kdouble
  if trig > 0 then
  reinit double
  endif
double:
  idoubleLimit:i = i(kdoubleLimit)
  idoubleLimit = limit:i(idoubleLimit, 1 / kr, 5)
  kdouble = linseg:k(0, idoubleLimit, 0, 0, 1, 1, 1)
  rireturn

  xout trig, kdiff
endop

instr 1
  a1:a = diskin2:a("drumsMlp.wav", 1, 0, 1)    // the live input

  noiseFloor_dB:k init -40                     // noisefloor, -90 to 0
  atck:k init 0.01                             // attack, 0.01 to 1
  dec:k init 0.5                               // decay, 0.01 to 2
  dec_ice:k init 0.5                           // ice_decay, 0.01 to 2

  pre:k init 12                                // predelay, 0 to 20

  response:i = 10                              // transient detect response time in milliseconds (set and forget)
  tthresh:k init 2.5                           // trans_thresh, 0 to 30
  lowThresh:k init -30                         // low_trans, -50 to -5
  doubleLimit:k init 0.05                      // double_limit, 0.01 to 0.5
  decThresh:k init 2                           // retrig_thresh, 0 to 30
  shape:k init 1                               // shape, 0.3 to 3
  compress_transients:k init 0                 // compress_trans, 0 to 12
  compress_sustain:k init 0                    // compress_sustain, 0 to 12
  compress_makeup:k init 0.5                   // compress_makeup, 0 to 1

  // empirical/adhoc adjustment
  trans_makeup:k = (compress_makeup * (compress_transients + 2) * 0.5) + (1 - compress_makeup)
  sustain_makeup:k = (compress_makeup * (compress_sustain + 2) * 0.5) + (1 - compress_makeup)

  krms:k = rms(a1)
  rms_dB:k = dbfsamp(krms)
  gate:k = (rms_dB < noiseFloor_dB ? 0 : 1)
  env:a = follow2(a1, 0.01, 0.3)

  // spectral analysis L2, low fft size, smoothing, custom window
  fftsize:i = 512
  overlap:i = 16
  wtype:i = 1
  win:i = ftgen(0, 0, fftsize, 20, 7, 1, 1.5)  // kaiser
  fsin:f = pvsanal(a1, fftsize, fftsize / overlap, fftsize, -win)
  smoothing:i = 0.002
  fsmooth:f = pvsmooth(fsin, smoothing, smoothing)

  arrsize:i = fftsize / 2 + 1
  // attempt to differentiate polyphonic overlapping transients
  ttrans:k init 0
  TransAmps:k[] init arrsize
  TransFreqs:k[] init arrsize
  TransPrevAmps:k[] init arrsize
  TransAmpsDiff:k[] init arrsize

  kAmps:k[] init arrsize
  kFreqs:k[] init arrsize
  kAmpsmooth:k[] init arrsize
  kFreqsmooth:k[] init arrsize
  flag:k = pvs2array(kAmps, kFreqs, fsin)
  flag = pvs2array(kAmpsmooth, kFreqsmooth, fsmooth)
  if changed(flag) > 0 then
  maxAmp:k = maxarray:k(kAmps)
  kFluxL2[] = limit(kAmps^2 - kAmpsmooth^2, 0, 9999) // L2 distance (limit, includes only positive changes)
  fluxL2:k = sumarray(kFluxL2)                 // sum of all distances
  // transient spectral differentiation
  if ttrans > 0 then
  TransAmps = kAmps
  TransFreqs = kFreqs
  TransAmpsDiff = limit(TransAmps - TransPrevAmps, 0, 9999) // speculative, corny, icy
  TransPrevAmps = TransAmps
  endif
  endif
  fluxL2_norm:k = divz:k(fluxL2, maxAmp^2, 0)  // normalized flux, independent of amplitude
  fluxL2_norm *= 0.15
  flux_env:a = follow2(a(fluxL2_norm), 0.01, 0.3)
  flux_env2:a = follow2(butterlp(limit(butterhp(a(fluxL2_norm), 2), 0, 1), 25), 0.01, 0.3)

  // attempt to differentiate polyphonic overlapping transients
  transspec_max:k = maxarray(TransAmpsDiff)
  transspec_norm:k = divz:k(1, transspec_max, 1)
  fspec_trans:f = pvsfromarray(TransAmpsDiff * limit(transspec_norm, 0, 1), TransFreqs, fftsize / overlap, fftsize, -win)
  spectrans:a = pvsynth(fspec_trans)           // ice

  trans_in:k = (k(flux_env2)^shape)
  amp_trans:k init 1                           // amp_trans, 0 to 1
  trans_in = trans_in * amp_trans * k(env) + trans_in * (1 - amp_trans) // mix in amp anvelope
  ttrans, tdiff:k TransientDetect dbfsamp(trans_in), response, tthresh, lowThresh, decThresh, doubleLimit
  ttrans *= gate
  ttrans_env:a = follow2(a(ttrans), atck, dec) // make amp envelop out of transient trigger clicks
  ttrans_env *= 1.83                           // normalize the transient envelope
  ttrans_env_ice:a = follow2(a(ttrans), atck, dec_ice) // make amp envelop out of transient trigger clicks
  ttrans_env_ice *= 1.83                       // normalize the transient envelope

  // delay audio in to sync with the analysis envelopes
  dly:a = vdelay(a1, pre, 50)

  // apply amp envelopes
  transients:a = dly * ttrans_env * (1 - tanh(env * compress_transients)) * trans_makeup
  transients_ice:a = spectrans * ttrans_env_ice * (1 - tanh(env * compress_transients)) * trans_makeup
  sustain:a = dly * ((1 - ttrans_env)^2) * (1 - tanh(env * compress_sustain)) * sustain_makeup

  transientlevel:k = ampdbfs(1)
  sustainlevel:k = ampdbfs(-96)
  spectranslevel:k = ampdbfs(-96)
  // aout = atransients*ktransientlevel+atransients_ice*kspectranslevel+asustain*ksustainlevel
  trans:a = transients * transientlevel + transients_ice * spectranslevel
  sus:a = sustain * sustainlevel
  width:k init 0.5                             // panwidth, 0 to 1
  left:a = trans * (0.5 + (width * 0.5)) + sus * (0.5 - (width * 0.5))
  right:a = sus * (0.5 + (width * 0.5)) + trans * (0.5 - (width * 0.5))
  outs left * 2.5, right * 2.5

endin
</CsInstruments>
<CsScore>
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
