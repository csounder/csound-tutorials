<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 704-modern.csd: A Phase Canon Written by a Grammar
// Michael Gogins. From The Csound Book, CD-ROM chapter 7. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Cosine@global:i = ftgen(42, 0, 8193, 11, 1)  // for gbuzz

// the rewriting rules of the grammar
Rules@global:S[] init 10
Rules[0] = "note transpose 2 note transpose 14 note tempo 2 transpose 7 note transpose -6 note tempo .5 transpose -6 note transpose 3 note rest transpose -2 note transpose 12 transpose -3 note transpose -3 note transpose -3 note transpose -3 note note transpose -12 note rest note"
Rules[1] = "cell0 cell0 cell1"
Rules[2] = "cell0 rest cell0 rest cell2"
Pen@global:i[] = fillarray(1, 0, 0.125, 60, 60, 0)  // instrument, start, length, key, decibels, pan
Stack@global:i[][] init 100, 6                       // the stack of pens
Depth@global:i init 0

// follows a program, one word after another
opcode pen(prog:S, iterations:i, scale:i):void
  while strlen(prog) > 0 do
    pos:i = strindex(prog, " ")
    word:S = strsub(prog, 0, pos)
    prog = strsub(prog, pos + 1, -1)
    if strcmp(word, "note") == 0 then
      schedule(Pen[0], Pen[1]*scale, Pen[2]*scale*1.5, 8 + (Pen[3] - 60)/12, 75, Pen[5])
      Pen[1] = Pen[1] + Pen[2]
    elseif strcmp(word, "rest") == 0 then
      Pen[1] = Pen[1] + Pen[2]
    elseif strcmp(word, "push") == 0 then
      Stack setrow Pen, Depth
      Depth += 1
    elseif strcmp(word, "pop") == 0 then
      Depth -= 1
      Pen = getrow(Stack, Depth)
    elseif strcmp(strsub(word, 0, 4), "cell") == 0 then
      if iterations > 0 then              // replace the name of the cell by its rule
        cell:i = strtod(strsub(word, 4, 5))
        pen(strcat(Rules[cell], " "), iterations - 1, scale)
      endif
    else                                  // all the other words have a number
      pos = strindex(prog, " ")
      num:i = strtod(strsub(prog, 0, pos))
      prog = strsub(prog, pos + 1, -1)
      if strcmp(word, "instrument") == 0 then
        Pen[0] = num
      elseif strcmp(word, "length") == 0 then
        Pen[2] = num
      elseif strcmp(word, "tempo") == 0 then
        Pen[2] = Pen[2]/num
      elseif strcmp(word, "transpose") == 0 then
        Pen[3] = Pen[3] + num
      elseif strcmp(word, "dynamics") == 0 then
        Pen[4] = Pen[4] + num
      elseif strcmp(word, "pan") == 0 then
        Pen[5] = num
      endif
    endif
  od
endop

instr 100                                 // p4: iterations, p5: time scale
  pen("push instrument 1 cell1 pop instrument 2 cell2 ", p4, p5)
endin
instr 1
  attack:i = 0.012
  irelease:i = 0.075
  sustain:i = p3 - (attack + irelease)
  if sustain > 0 goto longenvelope
  sustain = 0.001
  p3 = attack + sustain + irelease
longenvelope:
  freq:i = cpsoct(p4)
  amp:i = ampdb(p5 - 80) * 0.5
  env:k = expseg:k(0.00001, attack, amp, sustain, amp, irelease, 0.00001)
  sig1:a = pluck(1, freq, freq * 1.002, 0, 1)
  sig2:a = pluck(1, freq * 1.003, freq, 0, 1)
  sig:a = (sig1 + sig2) * env
  outch 1, sig * (0.5 - p6 / 2), 2, sig * (0.5 + p6 / 2)
endin

instr 2                                           // nelson marimba
  freq:i = cpsoct(p4)
  attack:i = 0.02
  irelease:i = p3
  p3 = attack + irelease
  amp:i = ampdb(p5 - 80) * 2
  form1:k = freq / 2.1
  form2:k = form1 * 2.1
  k1:k = expseg:k(0.000001, attack, amp, irelease, 0.000001)
  k2:k = linseg:k(1, attack, 1, irelease, 4)
  k10:k = linseg:k(2.25, attack, 3, irelease, 2)  // power to partials
  a1:a = gbuzz(k1 * k2, freq, k10, 0, 35, 42)
  a4:a = reson(a1, form2, form2 * 0.05, 1)
  a8:a = balance(a4, a1)
  outch 1, a8 * (1 - p6) / 2, 2, a8 * (1 + p6) / 2
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  iterations  scale
i 100  0     0    12          1

e 48  // time for the last notes
</CsScore>
</CsoundSynthesizer>
