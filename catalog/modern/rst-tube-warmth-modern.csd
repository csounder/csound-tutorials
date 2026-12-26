<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-tube-warmth-modern.csd: Tube Warmth
// Kevin Welsh. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

opcode tap_tubewarmth(ain:a, drive:k, blend:k):a

  setksmps 1

  drive = limit:k(drive, 0.1, 10)
  blend = limit:k(blend, -10, 10)

  prevdrive:k init 0
  prevblend:k init 0

  rdrive:k init 0
  rbdr:k init 0
  kpa:k init 0
  kpb:k init 0
  kna:k init 0
  knb:k init 0
  kap:k init 0
  kan:k init 0
  imr:k init 0
  kkc:k init 0
  srct:k init 0
  ksq:k init 0
  pwrq:k init 0

  if (prevdrive != drive || prevblend != blend) then

  rdrive = 12.0 / drive
  rbdr = rdrive / (10.5 - blend) * 780.0 / 33.0

  kpa = 2.0 * (rdrive * rdrive) - 1.0
  if (kpa > 0.000000001) then
  kpa = sqrt(kpa)
  elseif (kpa < 0.000000001) then
  kpa = sqrt(-kpa)
  else
  kpa = 0
  endif
  kpa = kpa + 1.0

  kpb = (2.0 - kpa) / 2.0
  kap = ((rdrive * rdrive) - kpa + 1.0) / 2.0

  kkc = 2.0 * (rdrive * rdrive) - 1.0
  if (kkc > 0.000000001) then
  kkc = sqrt(kkc)
  elseif (kkc < 0.000000001) then
  kkc = sqrt(-kkc)
  else
  kkc = 0
  endif
  kkc = 2.0 * kkc - 2.0 * rdrive * rdrive
  if (kkc > 0.000000001) then
  kkc = sqrt(kkc)
  elseif (kkc < 0.000000001) then
  kkc = sqrt(-kkc)
  else
  kkc = 0
  endif

  kkc = kpa / kkc

  srct = (0.1 * sr) / (0.1 * sr + 1.0)
  ksq = kkc * kkc + 1.0

  knb = ksq
  if (knb > 0.000000001) then
  knb = sqrt(knb)
  elseif (knb < 0.000000001) then
  knb = sqrt(-knb)
  else
  knb = 0
  endif
  knb = -1.0 * rbdr / knb

  kna = ksq
  if (kna > 0.000000001) then
  kna = sqrt(kna)
  elseif (kna < 0.000000001) then
  kna = sqrt(-kna)
  else
  kna = 0
  endif
  kna = 2.0 * kkc * rbdr / kna

  kan = rbdr * rbdr / ksq

  imr = 2.0 * kna + 4.0 * kan - 1.0
  if (imr > 0.000000001) then
  imr = sqrt(imr)
  elseif (imr < 0.000000001) then
  imr = sqrt(-imr)
  else
  imr = 0
  endif
  imr = 2.0 * knb + imr

  pwrq = 2.0 / (imr + 1.0)

  prevdrive = drive
  prevblend = blend

  endif

  prevmed:a init 0
  amed:a init 0
  prevout:a init 0

  kin:k = downsamp(ain)

  if (kin >= 0.0) then
  kmed:k = kap + kin * (kpa - kin)
  if (kmed > 0.000000001) then
  kmed = sqrt(kmed)
  elseif (kmed < 0.000000001) then
  kmed = sqrt(-kmed)
  else
  kmed = 0
  endif
  amed = (kmed + kpb) * pwrq
  else
  kmed = kap - kin * (kpa + kin)
  if (kmed > 0.000000001) then
  kmed = sqrt(kmed)
  elseif (kmed < 0.000000001) then
  kmed = sqrt(-kmed)
  else
  kmed = 0
  endif
  amed = (kmed + kpb) * pwrq * -1
  endif

  aout:a = srct * (amed - prevmed + prevout)

  kout:k = downsamp(aout)
  kmed = downsamp(amed)

  if (kout < -1.0) then
  aout = -1.0
  kout = -1.0
  endif

  kout = ((kout > 0.000000001 || kout < -0.000000001) ? kout : 0)
  kmed = ((kmed > 0.000000001 || kmed < -0.000000001) ? kmed : 0)

  prevmed = kmed
  prevout = kout

  xout aout

endop

// opcode to clip to a certain level and report back if clipped
opcode quickclip, ak, aj
  sig:a, cliplev:i xin

  if (cliplev < 0) then
  cliplev:i = 0.99
  endif

  // pre limiting here helps catch clipping on extreme amps
  sig = limit:a(sig, -1.125 * cliplev, cliplev * 1.125)
  kclip:k = rms(sig)

  if (kclip >= cliplev) then
  kclip = 1
  else
  kclip = 0
  endif

  xout sig, kclip
endop

// stereo version of quickclip calls mono version
opcode quickclip, aak, aaj
  sigL:a, sigR:a, cliplev:i xin
  sigL, clipL:k quickclip sigL, cliplev
  sigR, clipR:k quickclip sigR, cliplev
  kclip:k = clipL == 1 || clipR == 1 ? 1 : 0
  xout sigL, sigR, kclip
endop

instr 1

  test:k init 0                          // Test

  mono:k init 0                          // Mono
  kbypass:k init 0                       // OL
  pregain:k = ampdb(0)
  postgain:k = ampdb(0)
  drywet:k init 1                        // Dry/wet, -1 to 1
  kbalance:k init 0                      // Balance, -1 to 1

  drive:k init 0                         // Tube warmth: Drive, 0 to 10
  blend:k init 0                         // Tube warmth: Blend, -10 to 10

  // change bypass text
  if changed(kbypass) == 1 then
  if (kbypass == 1) then
  Sbuf:S = strcpyk("text(\"Bypassed\")")
  Sbuf2:S = strcpyk("visible(0)")
  else
  Sbuf = strcpyk("text(\"Bypass\")")
  Sbuf2 = strcpyk("visible(1)")
  endif
  chnset Sbuf, "bypass-c"
  chnset Sbuf2, "tube-c"
  endif

  // change mono/stereo text
  if changed(mono) == 1 then
  if (mono == 1) then
  Sbuf = strcpyk("text(\"Mono L + R\")")
  else
  Sbuf = strcpyk("text(\"Stereo In\")")
  endif
  chnset Sbuf, "mono-c"
  endif

  // handle audio inputs
  inL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  inR:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input

  if test == 1 then
  inL = oscil:a(0.75, 440)
  // ainL        diskin "fox.wav", 1, 0, 1
  inR = inL
  // ainL, ainR diskin "stereotest.wav", 1, 0, 1
  endif
  igoto test_init
  kgoto init_skip
test_init:
  Sbuf = strcpyk("visible(1)")
  chnset Sbuf, "test-c"
  chnset Sbuf, "debug"

init_skip:

  // mono collapse
  if mono == 0 then
  sigL:a = inL
  sigR:a = inR
  else
  sigL = (inL + inR) * 0.5
  sigR = sigL
  endif

  // apply pregain
  srcL:a = sigL * pregain
  srcR:a = sigR * pregain

  // check for and display input clipping
  sigL, sigR, kclip:k quickclip srcL, srcR
  if changed(kclip) == 1 then
  chnset sprintfk("value(%d)", kclip == 1 ? 1 : 0), "in-clip-c"
  endif

  // run tap_tubewarmth
  sigL = tap_tubewarmth(sigL, drive, blend)
  sigR = tap_tubewarmth(sigR, drive, blend)

  // apply postgain
  sigL = sigL * postgain
  sigR = sigR * postgain
  srcL = srcL * postgain
  srcR = srcR * postgain

  // dry/wet balance snippet
  sigL = (srcL * abs((drywet * 0.5) - 0.5)) + (sigL * ((drywet * 0.5) + 0.5))
  sigR = (srcR * abs((drywet * 0.5) - 0.5)) + (sigR * ((drywet * 0.5) + 0.5))

  // stereo balance snippet
  balL:a = (sigL * abs((kbalance - 1) * 0.5)) + (sigR * max(0, (kbalance * -0.5)))
  balR:a = (sigR * abs((kbalance + 1) * 0.5)) + (sigL * max(0, (kbalance * 0.5)))

  // check for and display output clipping
  sigL, sigR, kclip quickclip balL, balR
  if changed(kclip) == 1 then
  chnset sprintfk("value(%d)", kclip == 1 ? 1 : 0), "clip-c"
  endif

  // smooth bypass swap to avoid clicks
  kbypass = port(kbypass, 0.005)
  abypass:a = interp(kbypass)
  sigL = (inL * abypass) + (sigL * (1 - abypass))
  sigR = (inR * abypass) + (sigR * (1 - abypass))

  outs sigL, sigR
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
