<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-delayed-modern.csd: Delayed: Echoes with Everything
// Kevin Welsh. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// the knobs
gTestL@global:k init 0      // In out: Test L
gTestR@global:k init 0      // In out: Test R
gTestSt@global:k init 0     // In out: Test st
gBypass@global:k init 0     // In out: OL
gMono@global:k init 0       // In out: On
gSend@global:k init 0       // In out: Send, -90 to 30
gReturn@global:k init 0     // In out: Rturn, -90 to 30
gDrywet@global:k init 0     // In out: Dry/wet, -1 to 1
gBalance@global:k init 0    // In out: Balance, -1 to 1
gMode@global:k init 1       // Delay: Time mode, 1 to 3: Time in Sec | Beats | Taps per Beat
gTempomode@global:k init 1  // Delay: BPM, 1 to 2: Host DAW | Internal
gFeedback@global:k init 60  // Delay: Feedback %, 0 to 150
gLink@global:k init 0       // Delay: Link L+R
gPong@global:k init 0       // Delay: Ping pong
gSwap@global:k init 0       // Delay: Swap L+R
gSmooth@global:k init 0     // Delay: Smooth
gClear@global:k init 0      // Delay: Clear feedback
gHpfmode@global:k init 1    // Highpass: Mode, 1 to 2
gHpffreq@global:k init 10   // Highpass: Frequency, 10 to 15000
gHpfg@global:k init 0       // Highpass: Gain, -10 to 10
gHpfq@global:k init 0.5     // Highpass: Q/res, 0.01 to 1
gHpfdepth@global:k init 1   // Highpass: Depth, 0 to 8
gLpfmode@global:k init 1    // Lowpass: Mode, 1 to 2
gLpffreq@global:k init 15000 // Lowpass: Frequency, 10 to 15000
gLpfg@global:k init 0       // Lowpass: Gain, -10 to 10
gLpfd@global:k init 0       // Lowpass: Distort, 0 to 1
gLpfq@global:k init 0.5     // Lowpass: Q/res, 0.01 to 1
gLpfdepth@global:k init 1   // Lowpass: Depth, 0 to 8
gTempo@global:k init 60     // Delay: Tempo, 40 to 240
gDelayTL@global:k init 0.5  // Delay: L, 0.001 to 6
gDelayTR@global:k init 0.5  // Delay: R, 0.001 to 6
gDelayBL@global:k init 0.5  // Delay: L 2, 0.25 to 4
gDelayBR@global:k init 0.5  // Delay: R 2, 0.25 to 4
gDelayPBL@global:k init 2   // Delay: L 3, 1 to 16
gDelayPBR@global:k init 2   // Delay: R 3, 1 to 16
// #define DEBUG #1#

// headroom before OL lights and clipping is applied

// amount of portk on delay time if smooth is enabled

// Default BPM only used when host provides no BPM, or invalid BPM based on defined min/max

// Do not adjust these definitions

// These are modes for multifilt UDO

// these are used to convert combobox values to multifilt values
// they should match the order of HPF_MENU and LPF_MENU, remember 0 isn't used!
gihpfval@global:i[] = fillarray:i(0, 0, 1, 4, 9, 3, 6, 7, 10, 14, 15, 16, 11)
gilpfval@global:i[] = fillarray:i(0, 0, 2, 5, 8, 3, 6, 7, 13, 10, 14, 15, 16, 12)

// opcode to clip to a certain level and report back if clipped
opcode quickclip, ak, aj
  sig0:a, cliplev0:i xin
  sig:a = sig0
  cliplev:i = cliplev0
  kclip:k = rms(sig)

  if (cliplev < 0) then
  cliplev = db(-0.5)
  endif

  if (kclip >= cliplev) then
  kclip = 1
  else
  kclip = 0
  endif

  sig = limit:a(sig, -1 * cliplev, cliplev)

  xout sig, kclip
endop

// stereo version of opcode calls mono version
opcode quickclip, aak, aaj
  sigL0:a, sigR0:a, cliplev:i xin
  sigL:a = sigL0
  sigR:a = sigR0
  sigL, clipL:k quickclip sigL, cliplev
  sigR, clipR:k quickclip sigR, cliplev
  kclip:k = clipL == 1 || clipR == 1 ? 1 : 0
  xout sigL, sigR, kclip
endop

// flexible recursive filter
opcode multifilt, aa, aakkkkp
  sigL0:a, sigR0:a, kmode:k, freq:k, kq:k, kgain:k, loops:i xin
  sigL:a = sigL0
  sigR:a = sigR0

  if (loops == 0) then
  goto filt_skip
  endif

  if (kmode == 4) then
  sigL = butterhp(sigL, freq)
  sigR = butterhp(sigR, freq)
  elseif (kmode == 5) then
  sigL = butterlp(sigL, freq)
  sigR = butterlp(sigR, freq)
  elseif (kmode == 6) then
  sigL = butterbp(sigL, freq, abs(kq - 1) * (freq / 2))
  sigR = butterbp(sigR, freq, abs(kq - 1) * (freq / 2))
  elseif (kmode == 7) then
  sigL = butterbr(sigL, freq, abs(kq - 1) * (freq / 2))
  sigR = butterbr(sigR, freq, abs(kq - 1) * (freq / 2))
  elseif (kmode == 1) then
  sigL = pareq(sigL, freq, kgain, max(kq, 0.01), 1)
  sigR = pareq(sigR, freq, kgain, max(kq, 0.01), 1)
  elseif (kmode == 2) then
  sigL = pareq(sigL, freq, kgain, max(kq, 0.01), 2)
  sigR = pareq(sigR, freq, kgain, max(kq, 0.01), 2)
  elseif (kmode == 3) then
  sigL = pareq(sigL, freq, kgain, max(kq, 0.01), 0)
  sigR = pareq(sigR, freq, kgain, max(kq, 0.01), 0)
  elseif (kmode == 11) then
  sigL = rezzy(sigL, freq, (kq * 99) + 1, 1)
  sigR = rezzy(sigR, freq, (kq * 99) + 1, 1)
  elseif (kmode == 12) then
  sigL = rezzy(sigL, freq, (kq * 99) + 1, 0)
  sigR = rezzy(sigR, freq, (kq * 99) + 1, 0)
  elseif (kmode == 10) then
  sigL = moogladder(sigL, freq, kq)
  sigR = moogladder(sigR, freq, kq)
  elseif (kmode == 9) then
  sigL = atone(sigL, freq)
  sigR = atone(sigR, freq)
  elseif (kmode == 8) then
  sigL = tone(sigL, freq)
  sigR = tone(sigR, freq)
  elseif (kmode == 13) then
  sigL = lpf18(sigL, freq, kq, kgain)
  sigR = lpf18(sigR, freq, kq, kgain)
  elseif (kmode == 14) then
  sigL = reson(sigL, freq, abs(kq - 1) * (freq / 2), 1)
  sigR = reson(sigR, freq, abs(kq - 1) * (freq / 2), 1)
  elseif (kmode == 15) then
  sigL = resonr(sigL, freq, abs(kq - 1) * (freq / 2), 1)
  sigR = resonr(sigR, freq, abs(kq - 1) * (freq / 2), 1)
  elseif (kmode == 16) then
  sigL = resonz(sigL, freq, abs(kq - 1) * (freq / 2), 1)
  sigR = resonz(sigR, freq, abs(kq - 1) * (freq / 2), 1)
  endif

  if (loops <= 1) then
  kgoto filt_skip
  else
  sigL, sigR multifilt sigL, sigR, kmode, freq, kq, kgain, loops - 1
  endif
filt_skip:
  xout sigL, sigR
endop

// sets controls for filters
opcode multifiltvis(kmode:k, Sprefix:S):void

  if changed(kmode) == 1 then
  // show freq
  Sbuf:S = sprintfk("visible(%d)", kmode == 0 ? 0 : 1)
  chnset Sbuf, sprintfk("%sf_c", Sprefix)
  chnset Sbuf, sprintfk("%sdepth_c", Sprefix)
  // show q/res
  Sbuf = sprintfk("visible(%d)", kmode == 1 || kmode == 2 || kmode == 3 || kmode == 6 || kmode == 7 || kmode == 12 || kmode == 11 || kmode == 10 || kmode == 13 || kmode == 14 || kmode == 15 || kmode == 16 ? 1 : 0)
  chnset Sbuf, sprintfk("%sq_c", Sprefix)
  // show gain
  Sbuf = sprintfk("visible(%d)", kmode == 1 || kmode == 2 || kmode == 3 ? 1 : 0)
  chnset Sbuf, sprintfk("%sg_c", Sprefix)
  // show distortion
  Sbuf = sprintfk("visible(%d)", kmode == 13 ? 1 : 0)
  chnset Sbuf, sprintfk("%sd_c", Sprefix)
  // maybe make reseting filters when changed a selectable option in the future?
  // reset depth when filter changes for safety?
  // chnset k(1), sprintfk("%sdepth",Sprefix)
  // set defaults for q/res
  // ktemp = kmode==13 ? .2 : .7
  // chnset ktemp, sprintf("%sq",Sprefix)
  chnset sprintfk("show(%d), pos(1, 1)", kmode == 12 ? 1 : 0), "rezzy-popup"
  chnset sprintfk("text(m: %d)", kmode), "debug"
  endif
endop

// initialize non-0 variables in case widgets don't reload properly
chnset 1, "mode"
chnset 1, "tempomode"
chnset 1, "hpfmode"
chnset 1, "lpfmode"
chnset 1, "hpfdepth"
chnset 1, "lpfdepth"
chnset 10, "hpffreq"
chnset 15000, "lpffreq"
chnset 0.5, "hpfq"
chnset 0.5, "lpfq"
chnset 0.5, "delayTL"
chnset 0.5, "delayTR"
chnset 0.5, "delayBL"
chnset 0.5, "delayBR"
chnset 2, "delayPBL"
chnset 2, "delayPBR"
chnset 60, "feedback"
chnset 60, "tempo"

// main instrument
instr 1
  testL:k = gTestL
  testR:k = gTestR
  testSt:k = gTestSt
  kbypass:k = gBypass
  mono:k = gMono
  send:k = ampdb(gSend)
  kreturn:k = ampdb(gReturn)
  drywet:k = gDrywet
  kbalance:k = gBalance

  // read most of the delay widgets (time comes later)
  kmode:k = gMode
  tempomode:k = gTempomode
  kfb:k = gFeedback * 0.01
  link:k = gLink
  pong:k = gPong
  swap:k = gSwap
  smooth:k = gSmooth
  kclear:k = gClear

  // read hpf filter widgets
  hpfmode:k = gHpfmode
  hpffreq:k = gHpffreq
  hpfgain:k = gHpfg
  hpfgain = ampdb:k(hpfgain)
  hpfq:k = gHpfq
  hpfdepth:k = gHpfdepth

  // read lpf filter widgets
  lpfmode:k = gLpfmode
  lpffreq:k = gLpffreq
  lpfgain:k = gLpfg
  lpfdist:k = gLpfd
  lpfgain = ampdb:k(lpfgain)
  lpfq:k = gLpfq
  lpfdepth:k = gLpfdepth

  // Determine beat tempo based on tempomode
  if (tempomode == 1) then
  BPM:k = chnget:k("HOST_BPM")
  else
  BPM = gTempo
  endif

  // Adjust for Min/Max
  if (BPM < 40) || (BPM > 280) then
  BPM = 60
  endif

  // Beat time in seconds
  Btime:k = 60 / BPM

  // Read delay time widgets based off mode
  if (kmode == 1) then
  delL:k = gDelayTL
  delR:k = gDelayTR
  elseif (kmode == 2) then
  delL = gDelayBL
  delR = gDelayBR
  elseif (kmode == 3) then
  delL = gDelayPBL
  delR = gDelayPBR
  endif

  // Adjust widgets if linked
  if (link == 1) then
  if changed(delL) == 1 then
  if kmode == 1 then
  chnset delL, "delayTR"
  elseif kmode == 2 then
  chnset delL, "delayBR"
  elseif kmode == 3 then
  chnset delL, "delayPBR"
  endif
  elseif changed(delR) == 1 then
  if kmode == 1 then
  chnset delR, "delayTL"
  elseif kmode == 2 then
  chnset delR, "delayBL"
  elseif kmode == 3 then
  chnset delR, "delayPBL"
  endif
  endif
  endif

  // Adjust delay time for tempo as needed
  if (kmode == 2) then
  delL = delL * Btime
  delR = delR * Btime
  elseif (kmode == 3) then
  delL = Btime / delL
  delR = Btime / delR
  endif

  // metro for tap lights, can't update much faster than 10hz anyway
  kmL:k = metro(min(1 / delL, 10))
  kmR:k = metro(min(1 / delR, 10))

  // flash the tap lights in time with the delay
  if changed(kmL) == 1 then
  chnset sprintfk("value(%d)", kmL == 0 ? 1 : 0), "tapl-c"
  if (link == 1) then
  chnset sprintfk("value(%d)", kmL == 0 ? 1 : 0), "tapr-c"
  endif
  endif
  // only flash right tap if not linked
  if changed(kmR) == 1 && (link == 0) then
  chnset sprintfk("value(%d)", kmR == 0 ? 1 : 0), "tapr-c"
  endif

  // adjust for milliseconds
  delL = delL * 1000
  delR = delR * 1000

  // Calculate max delay time, the last number is the max number allowed in the "delayB" widgets
init_maxdel:
  maxdeltime:i = (60 / 40) * 1000 * 4

  // handle gui changes here
  if changed(mono) == 1 then
  // waiting for ternary string comparisons bug in csound
  // chnset sprintfk("text(%s)", kmono==1 ? "Mono L+R" : "Stereo In"),"mono-c"
  // update mono labels
  if (mono == 1) then
  Sbuf:S = strcpyk("text(\"Mono L + R\")")
  else
  Sbuf = strcpyk("text(\"Stereo In\")")
  endif
  chnset Sbuf, "mono-c"
  endif

  // update bypassed labels and turn off effect plants
  if changed(kbypass) == 1 then
  if (kbypass == 1) then
  Sbuf = strcpyk("text(\"Bypassed\")")
  Sbuf2:S = strcpyk("visible(0)")
  else
  Sbuf = strcpyk("text(\"Bypass\")")
  Sbuf2 = strcpyk("visible(1)")
  endif
  chnset Sbuf, "bypass-c"
  chnset Sbuf2, "delay-c"
  chnset Sbuf2, "hpf-c"
  chnset Sbuf2, "lpf-c"
  endif

  // Change visible time controls based on mode and tempomode
  if changed(kmode, tempomode) == 1 then
  chnset strcpyk("popuptext(test)"), "clip-c"
  chnset sprintfk("visible(%d)", kmode == 1 ? 1 : 0), "TimeL"
  chnset sprintfk("visible(%d)", kmode == 1 ? 1 : 0), "TimeR"
  chnset sprintfk("visible(%d)", kmode == 1 ? 0 : 1), "tempotest"
  chnset sprintfk("visible(%d)", kmode == 1 ? 0 : 1), "tempolabel"

  chnset sprintfk("visible(%d)", kmode == 2 ? 1 : 0), "BeatL"
  chnset sprintfk("visible(%d)", kmode == 2 ? 1 : 0), "BeatR"

  chnset sprintfk("visible(%d)", kmode == 3 ? 1 : 0), "PerBeatL"
  chnset sprintfk("visible(%d)", kmode == 3 ? 1 : 0), "PerBeatR"
  endif

  // change visible tempo controls based on mode, tempomode, and tempo
  if changed(kmode, tempomode, BPM) == 1 then
  chnset sprintfk("visible(%d) text(%5.2f)", kmode != 1 && tempomode == 1 ? 1 : 0, BPM), "hosttempo"
  chnset sprintfk("visible(%d)", kmode != 1 && tempomode == 2 ? 1 : 0), "tempobox"
  endif

  // convert filter modes from combobox to multifilt values
  tmp:k = gihpfval[hpfmode]
  hpfmode = tmp
  tmp = gilpfval[lpfmode]
  lpfmode = tmp

  // set widgets visibility based off mode
  multifiltvis hpfmode, "hpf"
  multifiltvis lpfmode, "lpf"

  // start processing audio
  // init feedback
  fbL:a init 0
  fbR:a init 0

  // Handle Inputs
  srcL:a = diskin2:a("drumloop.aif", 1, 0, 1) // the live input
  OwnR_1:a = srcL
  srcR:a = diskin2:a("drumloop.aif", 1, 0, 1) // the live input
  OwnR_2:a = srcR

  // keep a true dry copy for bypass
  dryL:a = srcL
  dryR:a = srcR

  // Mono input collapse
  if (mono == 1) then
  srcL = (srcL + srcR) * 0.5
  srcR = srcL
  endif

  // check for and display input clipping
  srcL, srcR, kclip:k quickclip srcL, srcR
  if changed(kclip) == 1 then
  chnset sprintfk("value(%d)", kclip == 1 ? 1 : 0), "in-clip-c"
  endif

  // Smooth delay time changes if enabled
  if (smooth == 1) then
  delL = port(delL, 0.3)
  delTL:a = interp(delL)
  delR = port(delR, 0.3)
  delTR:a = interp(delR)
  else
  delTL = delL
  delTR = delR
  endif

  // Delay the signal with feedback
  sigL:a = vdelay3((srcL * send) + fbL, delTL, maxdeltime)
  sigR:a = vdelay3((srcR * send) + fbR, delTR, maxdeltime)

  // reinit if filter depth changes
  if changed(hpfdepth) == 1 then
  reinit hpfinit
  endif
hpfinit:
  depth:i = i(hpfdepth)
  // run filter
  sigL, sigR multifilt sigL, sigR, hpfmode, hpffreq, hpfq, hpfgain, depth

  // set gain to dist value if LPF18
  lpfgain = lpfmode == 13 ? lpfdist : lpfgain

  // reinit if filter depth changes
  if changed(lpfdepth) == 1 then
  reinit lpfinit
  endif
lpfinit:
  depth = i(lpfdepth)
  // run filter
  sigL, sigR multifilt sigL, sigR, lpfmode, lpffreq, lpfq, lpfgain, depth

  // PingPong feedback if enabled
  if (pong == 0) then
  fbL = sigL * kfb
  fbR = sigR * kfb
  else
  fbR = sigL * kfb
  fbL = sigR * kfb
  endif

  // Clear feedback while button is held
  if (kclear == 1) then
  fbL = 0
  fbR = 0
  endif

  // Swap channels if needed
  if (swap == 1) then
  tmpL:a = sigL
  sigL = sigR
  sigR = tmpL
  endif

  // apply return gain
  sigL = sigL * kreturn
  sigR = sigR * kreturn

  sigL = (srcL * min((-1 * drywet) + 1, 1)) + (sigL * min((drywet + 1), 1))
  sigR = (srcR * min((-1 * drywet) + 1, 1)) + (sigR * min((drywet + 1), 1))

  srcL = (sigL * abs((kbalance - 1) * 0.5)) + (sigR * max(0, (kbalance * -0.5)))
  srcR = (sigR * abs((kbalance + 1) * 0.5)) + (sigL * max(0, (kbalance * 0.5)))

  // check for and display output clipping
  sigL, sigR, kclip quickclip srcL, srcR
  if changed(kclip) == 1 then
  chnset sprintfk("value(%d)", kclip == 1 ? 1 : 0), "clip-c"
  endif

  // smooth bypass swap to avoid clicks
  kbypass = port(kbypass, 0.03)
  abypass:a = interp(kbypass)
  sigL = (dryL * abypass) + (sigL * (1 - abypass))
  sigR = (dryR * abypass) + (sigR * (1 - abypass))

  outs sigL, sigR
endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
