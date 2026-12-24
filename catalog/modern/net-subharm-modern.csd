<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-subharm-modern.csd: Subharmonics by Holding Samples
// Paul M. Winkler. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)  // SINE

// ;;COPYRIGHT 1998 Paul M. Winkler,
// ++++
// Last modified: Fri Jun 18 00:52:34 1999

instr 1
  // subharmonic synthesis
  // version one -- downsampling
  // low ksmps (1 or 2) gives best-sounding results.
  straightgain:i = ampdb(p4)        // used as gains,
  down1gain:i = ampdb(p5)           // not amplitudes.
  down2gain:i = ampdb(p6)           // e.g. if arg is
  // 6, the gain is 2.
  // if arg. is -6,
  // gain is 0.5.
  // first generate some sound

  kcount:k init 0
  test:k init 0
  amp:k = expseg:k(0.001, 0.5, 1, p3 - 1, 1, 0.5, 0.0001)
  kpitch:k = linseg:k(0.9, p3, 1.3)
  a1:a = diskin:a("drumloop.aif", kpitch)
  a1 = a1 * 32768
  // afilt1  tonex  a1, 400, 4         ; HEAVY PRE-FILTERING.
  filt1:a = resonx(a1, 150, 200, 2, 1) // this could use some tweaking
  k1:k = downsamp(filt1)

  // now process channel 1.
  // this works by counting upward zero crossings in the
  // waveform.
  // the count is used to set the output to either 1 or -1
  // so we get a square waves at half (and a quarter) of
  // the input frequency.

  detect:k = trigger(k1, 0, 0)      // notice only upward zero-crossings
  if detect == 0 goto next1
  kcount = kcount + 1
  test = kcount % 4
next1:
  if test != 1 goto next2
  down1:a = a(1)
  down2:a = a(1)
  goto output
next2:
  if test != 2 goto next3
  down1 = -1
  down2 = 1
  goto output
next3:
  if test != 3 goto next4
  down1 = 1
  down2 = -1
  goto output
next4:
  down1 = -1
  down2 = -1
output:

  // choose your filter...

  // adown1  tone  adown1, kfreq * .04       ; TAKES OUT SOME HIGH END, BUT
  // still synth-sounding... looks like a triangle wave.
  // adown1  rezzy  adown1, 40, 30        ; PRETTY SMOOTH BUT ASYMMETRICAL.
  // adown1  tonex  adown1, 40, 7           ; DISTORTS WITH SOME INPUTS.
  down1 = resonx(down1, 35, 60, 4)  // very nice, near-sine output.
  down2 = resonx(down2, 30, 50, 4)
  // adown1  butterbp  adown1, 30, 10        ; OUTPUT LOOKS LIKE A TRIANGLE WAVE!
  down1 = dcblock(down1)
  down2 = dcblock(down2)
  down1 = balance(down1, filt1)     // restore dynamics.
  down2 = balance(down2, filt1)     // it's important to use filtered signal!
  a1 = a1 * straightgain
  outs (a1 + (down1 * down1gain)) / 56497, (a1 + (down2 * down2gain)) / 56497
endin
</CsInstruments>
<CsScore>
// GAINS:
// 1      at      dur   straight  down1   down2

i 1 0 3.88 -12 -1 -10
i 1 + 3.88 -95 4  4
</CsScore>
</CsoundSynthesizer>
