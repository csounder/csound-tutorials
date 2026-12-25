<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-algosplice-modern.csd: AlgoSplice
// Rory Walsh, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;  Splice Stutter
// ; by Rory Walsh
// ;  Adapted from his UDO "TrackerSplice"
// ; Adapted for CsoundForLive by Colman O'Reilly
// ; www.csoundforlive.com

gsegLength@global:k init 0.12             // Splice Length, 0.001 to 1.001
gmode@global:k init 1                     // Play Mode, 0 to 2
seed 0

turnon 10

opcode trackerSplice(sig:a, seglength:k, kmode:k):a

  setksmps 1
  indx:k init 0
  samp:k init 1
  aout:a init 0

  tbl:i = ftgentmp(0, 0, -(max(65536, 2^ceil(log(sr * 1.25) / log(2)))), -2, 0)
  seglength = seglength * sr
  ndx:a = phasor:a(sr / ftlen(tbl))
  tabw sig, ndx * ftlen(tbl), tbl
  ndx1:a = delay(ndx, 1)

  apos:a = samphold:a(ndx1 * ftlen(tbl), samp)

  if (kmode >= 1 && kmode < 2) then
  kpos:k = downsamp(apos)
  indx = (indx > seglength ? 0 : indx + 1)
  if (indx + kpos > ftlen(tbl)) then
  indx = -seglength
  endif
  aout = table:a(apos + indx, tbl, 0, 1)
  samp = 0

  elseif (kmode >= 2 && kmode < 3) then
  kpos = downsamp(apos)
  indx = ((indx + kpos) <= 0 ? ftlen(tbl) - kpos : indx - 1)
  aout = table:a(apos + indx, tbl, 0, 1)
  samp = 0

  else
  samp = 1
  aout = sig
  endif
  xout aout
endop
instr 1999                                // the end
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

  sigL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  sigR:a = sigL
  outL:a = trackerSplice(sigL, gsegLength, int(gmode))
  outR:a = trackerSplice(sigR, gsegLength, int(gmode))

  outs outL * 0.85, outR * 0.85

endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
