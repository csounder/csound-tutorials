<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// orc-fm-feedback-modern.csd: FM with Feedback and Delay
// Øyvind Brandtsegg. From The Csound Catalog: Orchestras That Waited for a Score. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// FM feedback instrument, regular oscillator
// Oeyvind Brandtsegg 2024

instr 1

  amp:i = ampdbfs(p4)
  cps:i = p5
  modindex_start:i = p6
  modindex_end:i = p7
  modindex:k = line:k(modindex_start, p3, modindex_end)
  feed_delay:k = p8                                // feedback delay time (phase synced)
  lpfilterfq:k = p9                                // bypass filter if cutoff above 20k
  hpfilterfq:k = p10                               // bypass filter if cutoff lower than 0.1
  am_stabilizer:i = p11                            // switch for AM in feedback

  // FM
  mod:a init 0                                     // init feedback signal
  mod = cps + (mod * modindex)
  car:a = oscili:a(1, mod)
  mod_:a = car                                     // route output to feedback

  // filtering of feedback signal
  lp_delay_compensate:k = 0
  hp_delay_compensate:k = 0
  if lpfilterfq < 20000 then
  mod_ = butterlp(mod_, lpfilterfq)
  lpfilterfq_ratio:k = divz:k(lpfilterfq, cps, 1)  // calculate filter delay at fundamental (source wave frequency), so we use the ratio between filter fq and fundamental fq
  lp_delay_compensate = -(1 / cps) * divz(1, lpfilterfq_ratio, 1) * 0.25
  endif
  if hpfilterfq > 0.1 then
  mod_ = butterhp(mod_, hpfilterfq)
  hpfilterfq_ratio:k = divz:k(cps, hpfilterfq, 1)  // opposite from for the LP filter, since our filter fq now is lower than the fundamental
  hp_delay_compensate = (1 / cps) * divz(1, hpfilterfq_ratio, 1) * 0.25 // so we use the ratio between filter fq and fundamental fq to get there
  endif

  // AM on feedback to avoid DC components (ala V.Lazzarini 2023)
  if am_stabilizer > 0 then
  mod = (mod_ * mod)
  else
  mod = mod_ * cps
  endif

  // feedback delay adjustment
  // sync delay to to pitch cycle (phase sync)
  // compensate for delay introduced by the filters and for the ksmps delay in the feedback
  feed_delay_:k = limit:k((feed_delay * (1 / cps)) - (1 / kr) + hp_delay_compensate + lp_delay_compensate, 0, 1)
  mod = vdelayx(mod, a(feed_delay_), 1, 4)

  // audio out
  outall car * amp
endin
</CsInstruments>
<CsScore>
// the first note is by the author, the others were written for this library
// amplitude (dB), pitch, index from, to, delay in periods, lowpass, highpass, AM stabilizer
i 1 0    4 -6 400 0 1.4 0.77 21000 0  0
i 1 4.2  4 -6 200 0 1.4 0.5  21000 0  0
i 1 8.4  4 -6 200 0 1.6 0.77 3000  0  0
i 1 12.6 4 -6 150 0 1.8 0.25 6000  20 0
i 1 16.8 4 -6 400 0 1.2 1.33 21000 0  0
i 1 21   4 -6 100 0 2   0.77 2000  10 0
e
</CsScore>
</CsoundSynthesizer>
