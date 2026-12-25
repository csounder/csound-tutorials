<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-bellreverb-modern.csd: Bell Reverb
// Brandon Bell. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// BellReverb
// Adapted by
// Brandon Bell
// 6/17/12

gkfb@global:k init 0.4                        // kfb
gfco@global:k init 17000                      // kfco
gtype@global:k init 0                         // type
gwet@global:k init 0.4                        // k Wet
seed 0
instr 1999                                    // the end
  event_i "e", 0, 30
endin

instr 10

  kevent:k init 1
  if (kevent == 1) then
  kevent = 7
  event "i", 1, 0, 31536000
  endif

endin

instr 1
  inL:a = diskin2:a("fox.wav", 1, 0, 1)       // the live input
  inR:a = inL
  ins:a = inL + inR

  kfb:k = port(gkfb, 0.01)
  fco:k = port(gfco, 0.01)

  wet:k = port(gwet, 0.01)

  // denorm ainL, ainR

  if (gtype == 0) then
  left:a, right:a reverbsc inL, inR, kfb, fco, sr, 0.5, 1
  // fblvl should be 0to1, fco should be 0to22500,

  elseif (gtype == 1) then

  out91:a init 0
  del01:a init 0
  del11:a init 0
  del51:a init 0
  del52:a init 0
  del91:a init 0
  del92:a init 0
  del93:a init 0

  // initialize
  sig0:a = ins
  flt01:a = butterlp(sig0, fco)               // pre-filter
  flt02:a = butterbp(0.5 * out91, 1000, 500)  // feed-back filter
  sum01:a = flt01 + 0.5 * flt02               // initial mix

  // all-pass 1
  sub01:a = del01 - 0.3 * sum01               // feedforward
  del01 = delay(sum01 + 0.3 * sub01, 0.008)   // feedback

  // all-pass 2
  sub11:a = del11 - 0.3 * sub01               // feedforward
  del11 = delay(sub01 + 0.3 * sub11, 0.012)   // feedback

  del21:a = delay(sub11, 0.004)               // delay 1
  del41:a = delay(del21, 0.017)               // delay 2

  // single nested all-pass
  sum51:a = del52 - 0.25 * del51              // inner feedforward
  out51:a = sum51 - 0.5 * del41               // outer feedforward
  del51 = delay(del41 + 0.5 * out51, 0.025)   // outer feedback
  del52 = delay(del51 + 0.25 * sum51, 0.062)  // inner feedback

  del61:a = delay(out51, 0.031)               // delay 3
  del81:a = delay(del61, 0.003)               // delay 4

  // double nested all-pass
  sum91:a = del92 - 0.25 * del91              // first inner feedforward
  sum92:a = del93 - 0.25 * sum91              // second inner feedforward
  out91 = sum92 - 0.5 * del81                 // outer feedforward
  del91 = delay(del81 + 0.5 * out91, 0.120)   // outer feedback
  del92 = delay(del91 + 0.25 * sum91, 0.076)  // first inner feedback
  del93 = delay(sum91 + 0.25 * sum92, 0.030)  // second inner feedback

  left = 0.3 * (0.8 * out91 + 0.8 * del61 * (kfb) + 1.5 * del21) // combine outputs
  right = 0.3 * (0.8 * out91 + 0.8 * del61 * (kfb) + 1.5 * del21) // combine outputs

  endif

  outL:a = ntrpol:a(inL, left, wet)
  outR:a = ntrpol:a(inR, right, wet)
  outs outL, outR

endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
i 10   0 40
</CsScore>
</CsoundSynthesizer>
