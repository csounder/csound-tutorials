<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-autotuner-modern.csd: The Worst Autotuner
// Josep M. Comajuncosas. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1
  setksmps 1
  // autotuner; josep m comajuncosas
  // aug=99
  // really puts your instrument out of tune ;-)
  ifreq:i = cpspch(p4)
  irand:i = birnd(0.5)
  kfreq:k init ifreq * (1 + irand)
  sig:a = poscil3:a(10000, kfreq, 1, 0.35)
  outall sig / 11703
  timout 0, 0.02, skip  // skip transient or 0 initial (optional)

  // track
  // prefilter
  alpf:a = tonex(sig, ifreq * 1.1, 20)
  klpf:k init 1

  lpf0:k = klpf
  klpf = downsamp(alpf)
  klpf = int(klpf)

  // zero-cross detector
  counter:k init 0
  flag:k init 0
  kpitch:k init ifreq
  pitch0:k init i(kpitch)

  // skip once reached intended pitch ?...

  flag1:k = ((klpf == 0) ? (flag=0 ? 1 : 0) : flag)
  if (flag1 == 0 && flag == 1) goto succeed
  goto failed
succeed:
  kpitch = divz:k(kr, counter, ifreq)
  counter = 0
  goto resume
failed:
  counter = counter + 1

resume:
  // printk 1/ifreq,kpitch
  flag = flag1

  // autotune
  kdf:k init 1.0005     // the bigger the faster but could cause clicks & other things ;-)

  if ((kpitch < ifreq && pitch0 < ifreq) || (kpitch > ifreq && pitch0 > ifreq)) goto nochange
  kdf = sqrt(kdf)

nochange:

  if kpitch < ifreq goto higher
lower:
  kfreq = kfreq / kdf
  goto next
higher:
  kfreq = kfreq * kdf
  goto next

next:
  pitch0 = kpitch
skip:
endin
</CsInstruments>
<CsScore>
// PITCHZERO.SCO

i 1 0 3 7.00
i 1 + . 8.00
i 1 . . 9.00
i 1 . . 6.00
i 1 . . 10.00
</CsScore>
</CsoundSynthesizer>
