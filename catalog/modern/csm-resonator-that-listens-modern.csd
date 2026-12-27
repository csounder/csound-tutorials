<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// csm-resonator-that-listens-modern.csd: COSMO: A Resonator That Listens
// Iain McCurdy and Bernt Isak Wærstad. From The Csound Catalog: COSMO: Csound On Stage Musical Operator. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode resony2(ain:a, kbf:k, kbw:k, num0:i, sep0:k, sepmode0:i, scl:i):a
  num:i = num0
  sep:k = sep0
  sepmode:i = sepmode0
  // IF 'Octaves (Total)' MODE SELECTED...
  if sepmode == 0 then
  rescale:i = divz:i(num, num - 1, 1)    // prevent error is number of filters = zero
  sep = sep * rescale                    // rescale separation
  // IF 'Hertz' MODE SELECTED...
  elseif sepmode == 1 then
  num = num + 1
  sep = num
  // IF 'Octaves (Adjacent)' MODE SELECTED...
  elseif sepmode == 2 then
  rescale = divz:i(num, num - 1, 1)      // prevent error is number of filters = zero
  sep = sep * rescale                    // rescale separation
  sep = sep * (num - 1)                  // rescale separation interval according to the number of filters chosen
  sepmode = 0
  endif
  aout:a = resony(ain, kbf, kbw, num, sep, sepmode, scl, 0)
  xout aout
endop
opcode ResonatorFollower(inL:a, inR:a, bf0:k, bw0:k, gain0:k, num0:k, sep0:k, sep20:k, ksepmode:k, kscl:k):(a, a)
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005) // create a variable function that rapidly ramps up to a set value
  kbf:k = bf0
  kbw:k = bw0
  kgain:k = gain0
  knum:k = num0
  sep:k = sep0
  sep2:k = sep20
  kbf = expcurve(kbf, 10)
  kbf = scale(kbf, 20000, 20)

  kbw = logcurve(kbw, 0.0001)
  kbw = scale(kbw, 1000, 0.01)

  kgain = scale(kgain, 1, 0.0001)

  knum = scale(knum, 80, 1)

  sep = scale(sep, 11, -11)

  sep2 = scale(sep2, 48, -48)

  kbf = portk(kbf, porttime)             // smooth movement of slider variable to create base frequency
  // krms rms (ainL + ainR) * 0.5
  // printk2 krms
  afollow:a = follow2((inL + inR) * 0.5, 0.1, 0.1)
  kfollow:k = downsamp(afollow)
  bwmod:k = scale(kfollow, 0.8, 1.5)
  bfmod:k = scale(kfollow, 100, 0)
  // kbfmod port kbfmod, 0.2
  kbw = kbw * bwmod
  kbf = kbf + bfmod
  sep = portk(sep, porttime)             // smooth movement of slider variable
  kSwitch:k = changed(kscl, knum, ksepmode) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                      // if i-rate variable change trigger is '1'...
  reinit START                           // begin a reinitialisation pass from label 'start'
  endif
START:
  isepmode:i = i(ksepmode)
  inum:i = i(knum)
  iscl:i = i(kscl)
  // CALL resony2 UDO
  resL:a = resony2(inL, kbf, kbw, inum, sep, isepmode, iscl)
  resR:a = resony2(inR, kbf, kbw, inum, sep, isepmode, iscl)
  rireturn                               // return from reinitialisation pass to performance time passes
  xout resL * kgain, resR * kgain        // SEND FILTER OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkgain
endop

instr 1
  Base:k init 0.35                       // Base frequency, 0 to 1
  Band:k init 0.75                       // Bandwidth, 0 to 1
  kGain:k init 0.3                       // Gain, 0 to 1
  Number:k init 0.12                     // Number of filters, 0 to 1
  Spread:k init 0.6                      // Spread in octaves, 0 to 1
  ain:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  aL:a, aR:a ResonatorFollower ain, ain, Base, Band, kGain, Number, Spread, 0.5, 0, 1
  outs aL, aR
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
