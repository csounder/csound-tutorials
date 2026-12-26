<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-reverse-modern.csd: Backwards, Live
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)
// http://iainmccurdy.org/csound.html

opcode Reverse, a, aKkkk                       // nb. CAPITAL K CREATE A K-RATE VARIABLE THAT HAS A USEFUL VALUE ALSO AT I-TIME
  ain:a, ktime:k, reverse:k, forward:k, link:k xin // read in input arguments
  // four windowing envelopes. An appropriate one will be chosen based on the reversed chunk duration
  env1:i = ftgenonce(0, 0, 131072, 7, 0, 1024, 1, 131072 - (1024 * 2), 1, 1024, 0) // for longest chunk times
  env2:i = ftgenonce(0, 0, 131072, 7, 0, 4096, 1, 131072 - (4096 * 2), 1, 4096, 0)
  env3:i = ftgenonce(0, 0, 131072, 7, 0, 16384, 1, 131072 - (16384 * 2), 1, 16384, 0)
  env4:i = ftgenonce(0, 0, 131072, 7, 0, 32768, 1, 131072 - (32768 * 2), 1, 32768, 0) // for shortest chunk times

  atime:a = interp(ktime)                      // interpolate to create a-rate version of k-time

  ratio:i = octave(1)

  trig:k = trigger(link, 0.5, 0)               // if 'Link L&R' is turned on restart delay time phasors to ensure sync between the two channels
  if trig=1 then
  reinit RESTART_PHASOR
  endif
RESTART_PHASOR:
  ptr:a = phasor:a((2 / ktime))                // create a moving phasor that with be used to tap the delay buffer
  rireturn
  if ktime < 0.2 then                          // if chunk time is less than 0.2... (very short)
  env:a = table3:a(ptr, env4, 1)               // create amplitude envelope
  elseif ktime < 0.4 then
  env = table3:a(ptr, env3, 1)
  elseif ktime < 2 then
  env = table3:a(ptr, env2, 1)
  else                                         // other longest bracket of delay times
  env = table3:a(ptr, env1, 1)
  endif
  ptr = ptr * atime                            // scale phasor according to the length of the delay time chosen by the user

  buffer:a delayr 4                            // + 0.01 ;create a delay buffer
  bwd:a = deltap3(ptr)                         // read audio from a tap within the delay buffer
  fwd:a = deltap3(atime)                       // forward delay
  delayw ain                                   // write audio into delay buffer

  // rireturn    ;RETURN FROM REINITIALISATION PASS
  xout bwd * env * reverse + (fwd * forward)   // send audio back to caller instrument. apply amplitude envelope to prevent clicks.
endop

instr 1
  timeL:k init 1                               // Time L, 0.01 to 4
  timeR:k init 1                               // Time R, 0.01 to 4
  spread:k = 1                                 // Spread, 0 to 1
  mix:k init 1                                 // Mix, 0 to 1
  level:k init 1                               // Level, 0 to 1
  reverse:k init 1                             // Reverse
  forward:k init 0                             // Forward
  TMod:k init 0                                // Time modulation
  PMod:k init 0                                // Pan modulation

  // link
  link:k init 0                                // Link L&R
  if link=1 && TMod=0 then
  trigL:k = changed(timeL, link)
  trigR:k = changed(timeR)
  if trigL=1 then
  chnset timeL, "timeR"
  elseif trigR=1 then
  chnset timeR, "timeL"
  endif
  endif

  a1:a = diskin2:a("fox.wav", 1, 0, 1)         // the live input
  a2:a = a1

  if TMod=1 then                               // if time modulation is selected....
  if link=0 then                               // and if 'link L&R' is off...
  time1:k = rspline:k(timeL, timeR, 0.2, 1)    // generate delay time value: random spline between ktimeL and ktimeR
  time2:k = rspline:k(timeL, timeR, 0.2, 1)
  timeL = limit:k(time1, 0.01, 4)              // assign to delay time variable and limit to prevent out of range values (possible with rspline)
  timeR = limit:k(time2, 0.01, 4)
  else
  time:k = rspline:k(timeL, timeR, 0.2, 1)
  timeL = limit:k(time, 0.01, 4)
  timeR = timeL                                // right channel delay the same as left
  endif
  endif

  rev1:a = Reverse(a1, timeL, reverse, forward, link) // call UDO
  rev2:a = Reverse(a2, timeR, reverse, forward, link)

  if PMod=1 then                               // if panning modulation is on...
  kpan:k = rspline:k(0, 1, 0.2, 1)             // pan position generated as a random spline
  ap1:a = (rev1 * kpan) + (rev2 * (1 - kpan))  // create new left channel
  ap2:a = (rev1 * (1 - kpan)) + (rev2 * kpan)  // create new right channel
  rev1 = ap1                                   // reassign left channel to new left channel
  rev2 = ap2                                   // reassign right channel to new right channel
  endif

  a1 = ntrpol:a(a1, rev1, mix)                 // dry/wet mix
  a2 = ntrpol:a(a2, rev2, mix)
  a1 = a1 * level                              // apply level control
  a2 = a2 * level
  spread = scale(spread, 1, 0.5)               // rescale from range 0 - 1 to 0.5 - 1
  aL:a = sum:a(a1 * spread, a2 * (1 - spread)) // create stereo mix according to Spread control
  aR:a = sum:a(a2 * spread, a1 * (1 - spread)) // create stereo mix according to Spread control
  outs aL * 0.85, aR * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
