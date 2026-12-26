<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-leslie-modern.csd: Leslie Speaker
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2016)

opcode DopplerSpin(sig:a, freq:k, AmpDepth:k, AmpPhase:k, PanDepth:k, DopDep:k, shape:i):(a, a)

  sine:i = ftgen(0, 0, 1024, 10, 1)
  Amp:a = osciliktp(freq, shape, AmpPhase)     // an LFO defines a variable used to modulate amplitude (note: variable phase). this models the location within the circle from which we are listening. no amplitude modulation represent represents our listening position being exactly central, maximum modulation represents us being near to the edge of a large circle. the control over phase of this LFO represents which edge we are closer to.
  Amp = (Amp * 0.5 * AmpDepth) + 0.5           // rescale and offset amplitude modulation LFO

  aPan:a = oscili:a((PanDepth * 0.5), freq, shape, 0.75) // an LFO defines a variable for panning control - i.e. whether sound is currently to out left or to out right. note that phase is 0.75 and therefore 0.75 radians (or 270 degrees out of phase) with the delay modulation
  aPan = aPan + 0.5                            // offset panning LFO

  MaxDelay:i = 4                               // define a variable that will be use for 'maximum delay time' (buffer length)
  DelTim:a = oscili:a(DopDep, freq, shape, 0)  // an LFO defines a variable for delay time (note phase at zero)
  DelTim = DelTim + DopDep                     // DELAY TIME VARIABLE 'aDelay' IS OFFSET TO STAY WITHIN THE POSITIVE DOMAIN

  // vdelayxw IS USED FOR THE DELAY READ/WRITE AS IT MODULATES THE WRITE POINTER RATHER THAN THE READ POINTER.
  // this is more appropriate in this example as the source is moving but the point of listening is stationary
  aDelTap:a = vdelay(sig * Amp, DelTim, MaxDelay) // , 16

  aL:a, aR:a pan2 aDelTap, aPan, 1             // APPLY PANNING TO SIGNAL OUTPUT FROM DELAY USING pan2 OPCODE. CREATE A NEW

  xout aL, aR
endop

gsine@global:i = ftgen(0, 0, 4096, 10, 1)      // sine wave
gtri@global:i = ftgen(0, 0, 1024, -7, 0, 512, 1, 512, 0) // triangle wave

gSrc@global:i = ftgen(0, 0, 4096, 10, 1, 0.5, 0.4, 0.01, 0.01, 0.01, 0.01, 0, 0.01) // waveform of a single tonewheel (not quite a sine wave)
// giAllOut ftgen 0,0,4096,31, giSrc, 1,1,0, 2,1,0, 3,1,0, 4,1,0, 8,1,0 ; composite of several tonewheels
gAllOut@global:i = ftgen(0, 0, 4096, 9, 1, 1, 0, 2, 1, 0, 3, 1, 0, 4, 1, 0, 5, 0.1, 0, 6, 0.1, 0, 7, 0.1, 0, 8, 1, 0) // composite of several tonewheels

instr 1                                        // a basic MIDI triggered organ sound
  Env:a = linsegr:a(0, 0.005, 1, 0.01, 0)      // anti-click envelope
  Mix:a = poscil:a(0.5 * Env, cpsmidinn(p4), gAllOut) // basic organ sound
  chnmix Mix, "send"                           // mix into send 'channel'
endin

instr 99                                       // a Leslie speaker effect
  Speed:k init 0                               // Fast
  // 0=slow 1=fast
  Mix:a = chnget:a("send")                     // read in organ sound from instr 1

  aL:a = diskin2:a("fox.wav", 1, 0, 1)         // the live input
  aR:a = aL
  Mix += aL + aR                               // mix both live audio in channels into the organ sound

  CF_High:k init 800                           // Tweeter: Cutoff, 20 to 8000
  CF_Low:k init 800                            // Woofer: Cutoff, 20 to 8000

  HF_Slow:k init 48                            // Tweeter: RPM slow, 5 to 1000
  HF_Fast:k init 400                           // Tweeter: RPM fast, 5 to 1000

  LF_Slow:k init 40                            // Woofer: RPM slow, 5 to 1000
  LF_Fast:k init 342                           // Woofer: RPM fast, 5 to 1000

  HF_Damp:k init 0.5                           // Tweeter: Damping, 0.01 to 8
  LF_Damp:k init 1.5                           // Woofer: Damping, 0.01 to 8

  HF_Trem:k = chnget:k("HF_Trem")              // tremolo modulation depth
  LF_Trem:k = chnget:k("LF_Trem")

  HF_Dop:k init 0.2                            // Tweeter: Doppler, 0 to 2
  LF_Dop:k init 0.1                            // Woofer: Doppler, 0 to 2

  HF_Pan:k init 0.4                            // Tweeter: High frequency pan, 0 to 1
  LF_Pan:k init 0.4                            // Tweeter: High frequency pan 2, 0 to 1

  HF_Amp:k init 0.3                            // Tweeter: Amplitude, 0 to 1
  LF_Amp:k init 0.3                            // Woofer: Amplitude, 0 to 1

  aLF:a = butlp(Mix, CF_Low)                   // woofer audio signal
  aHF:a = buthp(Mix, CF_High)                  // tweeter audio signal

  if Speed == 0 then                           // if speed is slow
  LF_Speed:k = LF_Slow                         // set woofer speed to slow speed as defined in the set-up pop-up
  HF_Speed:k = HF_Slow                         // set tweeter speed to slow speed as defined in the set-up pop-up
  else
  LF_Speed = LF_Fast                           // set woofer speed to slow speed as defined in the set-up pop-up
  HF_Speed = HF_Fast                           // set tweeter speed to slow speed as defined in the set-up pop-up
  endif

  portramp:k = linseg:k(0, 0.01, 1)            // portamento time ramps up quickly from zero
  LF_Speed = portk(LF_Speed, LF_Damp)          // damp speed change from
  HF_Speed = portk(HF_Speed, HF_Damp)

  HF_L:a, HF_R:a DopplerSpin aHF, HF_Speed, HF_Amp, 0.5, HF_Pan, HF_Dop, gsine // call UDO
  LF_L:a, LF_R:a DopplerSpin aLF, LF_Speed, LF_Amp, 0.5, LF_Pan, LF_Dop, gsine

  outs HF_L, HF_R
  outs LF_L, LF_R

  // graphical rotating speakers
  PhsTweeter:k = poscil:k(1, HF_Speed, gtri)
  PhsWoofer:k = poscil:k(1, LF_Speed, gtri)
  trig:k = metro(16)
  if trig == 1 then
  Smsg:S = sprintfk("bounds(%d, 10, %d, 16)", 122 + (8 * (1 - PhsTweeter)), PhsTweeter * 16)
  chnset Smsg, "TweeterID"
  Smsg = sprintfk("bounds(%d, 33, %d, 40)", 110 + (20 * (1 - PhsWoofer)), PhsWoofer * 40)
  chnset Smsg, "WooferID"
  endif

  chnclear "send"                              // clear audio send channel (organ)
endin

instr 1000                                     // launches plant popups
  launch:k init 0

  pressed:k = chnget:k("setup_Button")
  if changed(pressed) == 1 then
  Smsg:S = sprintfk("show(%d), pos(1, 19)", launch)
  chnset Smsg, "setupPlant"
  endif
  launch = 1
endin
</CsInstruments>
<CsScore>
i 99   0 40
i 1000 0 40
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
