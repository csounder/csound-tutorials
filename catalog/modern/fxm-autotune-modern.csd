<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-autotune-modern.csd: Autotune
// Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab3@global:i = ftgen(3, 0, 8, -2, 0, 2, 4, 5, 7, 9, 11, 12)  // major mode
Tab4@global:i = ftgen(4, 0, 8, -2, 0, 2, 3, 5, 7, 8, 10, 12)  // minor mode
Tab5@global:i = ftgen(5, 0, 16384, 20, 1)

opcode PitchShifter(sig:a, kpitch:k, fdb:k, del:i, win:i):a
  setksmps 1                          // kr=sr
  delrate:k = (kpitch - 1) / del
  vdel:a = phasor:a(-delrate)         // 1 to 0
  vdel2:a = phasor:a(-delrate, 0.5)   // 1/2 buffer offset
  fade:a = tablei:a(vdel, win, 1, 0, 1) // crossfade windows
  fade2:a = tablei:a(vdel2, win, 1, 0, 1)
  dump:a delayr del
  tap1:a = deltapi(vdel * del)        // variable delay taps
  tap2:a = deltapi(vdel2 * del)
  mix:a = tap1 * fade + tap2 * fade2  // fade in/out the delay taps
  delayw sig + mix * fdb              // in+feedback signals
  xout mix
endop

// autotune
// aout Autotune asig,ism,ikey,ifn[,imeth]

// ism - smoothing time in secs
// ikey - key (0 = C,... ,11 = B
// ifn - table containing scale pitch classes (7)
// imeth - pitch track method: 0 - pitch (default)
// 1 - ptrack, 2 - pitchamdf

opcode Autotune, a, aiiio

  winsize:i = 1024
  base:i = 440
  basemidi:i = 69

  sig:a, ism:i, trans:i, ifn:i, im:i xin

  if im == 0 then
  kfr:k, amp:k pitch sig, 0.1, 6.00, 9.00, 0
  kfr = cpsoct(kfr)
  elseif im == 1 then
  kfr, amp ptrack sig, 1024
  else
  kfr, amp pitchamdf sig, 130, 1040
  endif

  if (kfr > 10) kgoto ok
  kfr = 440
ok:

  temp:k = 12 * (log(kfr / base) / log(2)) + basemidi
  tet:k = round(temp)

  pos:k init 0
  trans:i = 2
test:
  note:k = table:k(pos, ifn)          // get a pitch class from table
  ktest:k = tet % 12                  // note mod 12
  note = (note + trans) % 12          // plus transpose interval mod 12
  if ktest == note kgoto next         // test if note matches pitch class + transposition
  pos = pos + 1                       // increment table pos
  if pos >= 7 kgoto shift             // if more than or pitch class set we need to shift it
  kgoto test                          // loop back

shift:
  if (temp >= tet) kgoto plus
  tet = tet - 1
  kgoto next
plus:
  tet = tet + 1

next:
  pos = 0
  target:k = base * (2^((tet - basemidi) / 12))
  ratio:k = target / kfr
  ratioport:k = port(ratio, ism, base)

  aout:a = PitchShifter(sig, ratioport, 0, 0.1, 5)

  xout aout
endop

instr 1

  ain:a = diskin2:a("fox.wav", 1, 0, 1) // the live input

  nterv1:i = 2^(p6 / 12)
  nterv2:i = 2^(p7 / 12)

  in2:a = PitchShifter(ain * 0.5, nterv1, 0, 0.1, 5)
  in3:a = PitchShifter(ain * 0.5, nterv2, 0, 0.1, 5)

  aout:a = Autotune(ain, 0.01, p4, p5)
  out2:a = Autotune(in2, 0.01, p4, p5)
  out3:a = Autotune(in3, 0.01, p4, p5)

  outall (aout + out2 + out3) * 0.5

endin
</CsInstruments>
<CsScore>
// key mode intvl1 intvl2(semitones)
i 1 0 30 0 3 -5 4  // C major 6-4 harmonies
i 1 + 15 0 4 -3 5  // C minor (natural) 6-3 harmonies
</CsScore>
</CsoundSynthesizer>
