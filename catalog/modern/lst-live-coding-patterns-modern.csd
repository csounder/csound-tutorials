<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lst-live-coding-patterns-modern.csd: Live Coding with Patterns in Arrays
// Hlöðver Sigurðsson. From The Csound Catalog: Last Finds. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode StrayLen, i, Sjj
  // returns the number of elements in Stray. elements are defined by two seperators as ASCII coded characters: isep1 defaults to 32 (= space), isep2 defaults to 9 (= tab). if just one seperator is used, isep2 equals isep1
  Stray:S, isepA:i, isepB:i xin
  // ;define the seperators
  sep1:i = (isepA == -1 ? 32 : isepA)
  sep2:i = (isepA == -1 && isepB == -1 ? 9 : (isepB == -1 ? sep1 : isepB))
  Sep1:S = sprintf("%c", sep1)
  Sep2:S = sprintf("%c", sep2)
  // ;initialize some parameters
  len:i = strlen(Stray)
  icount:i = 0                    // number of elements
  warsep:i = 1
  ndx:i = 0
  if len == 0 igoto end           // don't go into the loop if String is empty
loop:
  Snext:S = strsub(Stray, ndx, ndx + 1) // next sign
  sep1p:i = strcmp(Snext, Sep1)   // returns 0 if Snext is sep1
  sep2p:i = strcmp(Snext, Sep2)   // 0 if Snext is sep2
  if sep1p == 0 || sep2p == 0 then // if sep1 or sep2
  warsep = 1                      // tell the log so
  else                            // if not
  if warsep == 1 then             // and has been sep1 or sep2 before
  icount = icount + 1             // increase counter
  warsep = 0                      // and tell you are ot sep1 nor sep2
  endif
  endif
  loop_lt ndx, 1, len, loop
end:
  xout icount
endop

opcode StrayGetNum, k, Skjj
  // returns kelindex in Stray. this element must be a number
  Str:S, kelindx:k, isepA:i, isepB:i xin
  // ;define the seperators
  sep1:i = (isepA == -1 ? 32 : isepA)
  sep2:i = (isepA == -1 && isepB == -1 ? 9 : (isepB == -1 ? sep1 : isepB))
  Sep1:S = sprintf("%c", sep1)
  Sep2:S = sprintf("%c", sep2)
  // ;initialize some parameters
  Stray:S = strcpyk(Str)          // make sure to update in performance
  len:k = strlenk(Stray)
  startsel:k = -1                 // startindex for searched element
  endsel:k = -1                   // endindex for searched element
  kel:k = 0                       // actual number of element while searching
  warleer:k = 1
  ndx:k = 0
  if len == 0 kgoto end           // don't go into the loop if Stray is empty
loop:
  Snext:S = strsubk(Stray, ndx, ndx + 1) // next sign
  sep1p:k = strcmpk(Snext, Sep1)  // returns 0 if Snext is sep1
  sep2p:k = strcmpk(Snext, Sep2)  // 0 if Snext is sep2
  // ;next sign is not SEP1 nor SEP2
  if sep1p != 0 && sep2p != 0 then
  if warleer == 1 then            // first character after a seperator
  if kel == kelindx then          // if searched element index
  startsel = ndx                  // set it
  warleer = 0
  else                            // if not searched element index
  kel = kel + 1                   // increase it
  warleer = 0                     // log that it's not a seperator
  endif
  endif
  // ;next sign is SEP1 or SEP2
  else
  if startsel > -1 then           // if this is first selector after searched element
  endsel = ndx                    // set iendsel
  kgoto end                       // break
  else
  warleer = 1
  endif
  endif
  loop_lt ndx, 1, len, loop
end:
  Snum:S = strsubk(Stray, startsel, endsel)
  Snum init "nan"
  num:k = strtodk(Snum)
  xout num
endop

opcode patternizer(iTimeSignature:i, iBPM:i, Spattern:S):(k, k, k)
  // Give it a string with numbers and it outputs trigger 1 or no-trigger 0
  // Example ktrigger patternizer 4, 120, "0 1 2 3"
  // Made by Hlödver Sigurdsson 2016
  OffTrigger:k init -1
  PatLen:i = StrayLen(Spattern)
  PatMax:k = StrayGetNum(Spattern, PatLen - 1)
  rate_counter:k = timek:k()
  OneSecond:i = kr
  BeatsPerSecond:i = iBPM / 60
  TicksPerBeat:i = OneSecond / BeatsPerSecond
  BeatCounts:k = (ceil(PatMax) >= iTimeSignature ? ceil((PatMax + 0.00001) / iTimeSignature) * iTimeSignature : iTimeSignature)
  PatternLength:k = (iTimeSignature < 1 ? ceil(PatMax) * TicksPerBeat : BeatCounts * TicksPerBeat)
  Index:k init 0
  NextEvent:k = StrayGetNum(Spattern, Index % PatLen)
  LastEvent:k = StrayGetNum(Spattern, (PatLen - 1))
  if int(rate_counter % PatternLength) == int(TicksPerBeat * LastEvent) then
  OffTrigger += 1
  endif
  if int(rate_counter % PatternLength) == int(TicksPerBeat * NextEvent) then
  kTrigger:k = 1
  Index += 1
  else
  kTrigger = 0
  endif
  xout kTrigger, OffTrigger, Index
endop

opcode reviver(instrnum:i):void
  kActive:k = active:k(instrnum)
  if kActive < 1 then
  schedkwhen 1, 0, 0, instrnum, 0, 10000
  endif
endop

gSaw@global:i = ftgen(0, 0, 2^10, 10, 1, 1 / 2, 1 / 3, 1 / 4, 1 / 5, 1 / 6, 1 / 7, 1 / 8, 1 / 9)

opcode declick(ain:a):a
  if p3 < 0.2 then
  env:a = linseg:a(0, 0.001, 1, p3 - 0.01, 1, 0.008, 0, 0.01, 0)
  else
  env = linseg:a(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0)
  endif
  xout ain * env                  // apply envelope and write output
endop

opcode phmod(amp0:i, freq:i):a
  // Simple phase modulator
  // Hlödver Sigurdsson
  amp:i = amp0
  amp = ampdb(amp)
  ut1:a = phasor:a(freq)
  kline:k = line:k(freq, 0.1, freq * 2)
  line2:k = line:k(freq * 4, 0.1, freq)
  ut2:a = phasor:a(freq * 1.5)
  ut3:a = ut2 * ut2 * ut1
  ut4:a = ut2 * ut3
  ut5:a = declick(ut4 * amp)
  xout ut5 / 2
endop

opcode sawtooth(amp0:i, freq:i):a
  amp:i = amp0
  amp = ampdb(amp)
  aut:a = oscil:a(amp, freq, gSaw)
  res:a = reson(aut, freq / 2, freq / 3.5)
  asum:a = sum:a(aut, res)
  ut2:a = declick(asum / 2)
  xout aut
endop

opcode sweet(amp0:i, freq:i):a
  amp:i = amp0
  amp = ampdb(amp)
  AmpEnv:k = adsr:k(0.2, 0.01, 1, 2)
  FreEnv:k = adsr:k(0.4, 1.2, 0.7, 2)
  Saw1:a = vco2(amp, freq, 4, 0.5)
  Saw2:a = vco2(amp, freq * 1.005, 4, 0.5)
  Filt:a = butlp((Saw1 + Saw2), FreEnv * 800 + 600)
  decl:a = linseg:a(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0)
  aOut:a = Filt * AmpEnv
  aOut = aOut * decl
  xout aOut * decl
endop

instr 1
  reviver 2                       // revive instrument 2 when 1 pattern round has ended
  reviver 3                       // same for instrument 3
endin

instr 2
  kTrigger:k, OffTrigger:k, Index:k patternizer 4, 120, "0 1 2 3 3.5"
  kFreqs:k[] = fillarray:k(400, 500, 500, 700)
  kDurs:k[] = fillarray:k(0.1, 0.1, 0.5, 2)
  schedkwhen kTrigger, 0, 0, 100, 0, kDurs[Index % lenarray(kDurs)], kFreqs[Index % lenarray(kFreqs)], -24
  if OffTrigger == 1 then
  turnoff
  endif
endin

instr 3
  kTrigger:k, OffTrigger:k, Index:k patternizer 4, 120, "0 5 9 13"
  kFreqs:k[] = fillarray:k(90, 120, 150, 95)
  kDurs:k[] = fillarray:k(5, 4, 3, 6)
  schedkwhen kTrigger, 0, 0, 100, 0, kDurs[Index % lenarray(kDurs)], kFreqs[Index % lenarray(kFreqs)], -16
  if OffTrigger == 1 then
  turnoff
  endif
endin

instr 100                         // giving it a named instrument in this particular example causes instrument number conflicts
  aout:a = sweet(p5, p4)
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 30
e
</CsScore>
</CsoundSynthesizer>
