<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 705-modern.csd: A Hierarchy of Cells
// Michael Gogins. From The Csound Book, CD-ROM chapter 7. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Cosine@global:i      = ftgen(42, 0, 8193, 11, 1)  // for gbuzz
Harpsichord@global:i = ftgen(46, 0, 2049, 7, -1, 1024, 1, 1024, -1)  // triangle

// the rewriting rules of the grammar
Rules@global:S[] init 10
Rules[0] = "note transpose 12 transpose -4 note rest dynamics 2 transpose 2 note transpose -5 note note dyanmics .5 transpose -5 note rest"
Rules[1] = "cell0 transpose 2 rest cell0 dynamics 0.9090909090909 transpose -2 cell0 transpose -5 dynamics 1.1 note transpose 5 note rest"
Rules[2] = "cell1 transpose -5 cell1 transpose 5 note cell2"
Rules[3] = "cell1 advance .375 transpose 3 cell1 transpose -3 cell3"
Rules[4] = "cell3 transpose 6 advance 1.25 cell4 transpose -6 cell3"
Rules[5] = "cell3 transpose 6 rest cell5 transpose -6 cell3"
Rules[6] = "push push push instrument 1 pan -.5 cell5 pop transpose -12 intrument 3 pan 0 cell4 pop instrument 2 pan .5 cell4 pop transpose -12 instrument 3 cell5 transpose 12"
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
      schedule(Pen[0], Pen[1]*scale, .9, 8 + (Pen[3] - 60)/12, 66+(Pen[4]-60)*.05, Pen[5])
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
  pen("length .75 push tempo .5 cell6 pop transpose 5 cell6 cell6 ", p4, p5)
endin
instr 1                                           // nelson marimba
  freq:i = cpsoct(p4)
  attack:i = 0.02
  irelease:i = p3
  p3 = attack + irelease
  amp:i = ampdb(p5 - 80) * 0.5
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

instr 2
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

instr 3                                           // kelley harpsichord
  freq:i = cpsoct(p4)
  amp:i = ampdb(p5 - 80) * 0.35
  env:k = expon:k(amp, p3, amp * 0.001)
  plk:a = pluck(amp, freq, freq, 0, 1)
  harp:a = oscil:a(env, freq, 46)
  sig:a = linen:a(plk + harp, 0, p3, 0.02)
  outch 1, sig * (1 - p6) / 2, 2, sig * (1 + p6) / 2
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  iterations  scale
i 100  0     0    5           .25

e 58  // time for the last notes
</CsScore>
</CsoundSynthesizer>
