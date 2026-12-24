<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-physmtx5-modern.csd: Big Door
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 256, 1, 512, -1, 256, 0)
Tab3@global:i = ftgen(3, 0, 1024, 7, 0, 512, 1, 512, 0)

// big door
// coded:        1/22/97 hans mikelson
zakinit 30, 30

// big door
instr 1

  dur:i = p3
  iamp:i = p4                                      // amplitude
  fqc:i = cpspch(p5)                               // convert to frequency
  tab1:i = p6                                      // initial table
  meth:i = p7                                      // method
  ruff:i = p8

  kamp:k = linseg:k(0, 0.001, iamp, dur - 0.002, iamp, 0.001, 0) // declick

  plk:a = pluck(kamp, fqc, fqc, tab1, meth, ruff)  // pluck waveguide model
  outall plk                                       // write to output
endin

instr 8                                            // drum stick 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  itab:i = p6
  fco:i = p7
  meth:i = p8
  ioutch:i = p9

  if (meth != 1) goto next1
  shape:a = oscil:a(amp, fqc, itab)
  goto finish
next1:
  shape = rand:a(amp)
finish:

  stick:a = tone(shape, fco)
  zawm stick, ioutch

endin

instr 9                                            // a square drum

  amp:i = p4
  fqc:i = cpspch(p5)
  length:i = p6
  width:i = p7
  fdbkdrum:i = p8 / 3
  fcodrum:i = p9
  itube:i = p10
  fdbktube:i = p11
  fcotube:i = p12
  chin:i = p13
  diagnl:i = sqrt(width * width + length * length)

  nodea:a init 0
  nodeb:a init 0
  nodec:a init 0
  noded:a init 0
  filtr:a init 0

  stick:a = zar(chin)

  // amplitude envelope
  ampenv:k = linseg:k(0, 0.001, p4, p3 - 0.002, p4, 0.001, 0)

  // delay lines
  lineab:a = delay(nodea + stick + filtr, length / fqc)
  lineba:a = delay(nodeb + stick + filtr, length / fqc)
  linebc:a = delay(nodeb + stick + filtr, width / fqc)
  linecb:a = delay(nodec + stick + filtr, width / fqc)
  linecd:a = delay(nodec + stick + filtr, length / fqc)
  linedc:a = delay(noded + stick + filtr, length / fqc)
  linead:a = delay(nodea + stick + filtr, width / fqc)
  lineda:a = delay(noded + stick + filtr, width / fqc)
  lineac:a = delay(nodea + stick + filtr, diagnl / fqc)
  lineca:a = delay(nodec + stick + filtr, diagnl / fqc)
  linebd:a = delay(nodeb + stick + filtr, diagnl / fqc)
  linedb:a = delay(noded + stick + filtr, diagnl / fqc)

  // filter the delayed signal and feedback into the delay.
  // implements DC blocking.
  suma:a = -(lineba + lineca + lineda) * fdbkdrum
  filta:a = butterlp(suma, fcodrum)
  nodea = butterhp(filta, 10)

  // node b
  sumb:a = -(lineba + lineca + lineda) * fdbkdrum
  filtb:a = butterhp(sumb, fcodrum)
  nodeb = butterhp(filtb, 10)

  // node c
  sumc:a = -(lineba + lineca + lineda) * fdbkdrum
  filtc:a = butterhp(sumc, fcodrum)
  nodec = butterhp(filtc, 10)

  // node d
  sumd:a = -(lineba + lineca + lineda) * fdbkdrum
  filtd:a = butterhp(sumd, fcodrum)
  noded = butterhp(filtd, 10)

  // body resonance
  atube:a = delay(nodea, itube / fqc)
  filtr = butterlp(atube, fcotube)
  filtr = filtr * fdbktube

  // scale and output
  outall nodea * ampenv
  zacl 0, 30

endin
</CsInstruments>
<CsScore>
// BIG DOOR

//    sta  dur  amp    pitch  func  method  rough
// I1  0    1    10000  7.00   1     3       .5

//    sta  dur  amp  table  fco   method  outch
// I8  .01  .002 10   2      100   0       1
// I8  .01  .02  10   2      2000  1       1
//    sta  dur  amp   pitch  length  width  fdbkdrum  fcodrum  tubel  fdbktube  fcotube  inch
// I9  0    1    8000  4.00   1       .47    .8        100      1.7    .5        500      1
//  STA DUR AMP PITCH TABLE FCO  METHOD OUTCH
i 8 .01 .02 10  5.00  2     2000 0      1
i 8 .01 .01 5   5.00  3     2000 1      1
//  STA DUR AMP  PITCH LENGTH WIDTH FDBKDRUM FCODRUM TUBEL FDBKTUBE FCOTUBE INCH
i 9 0   1   .244 5.00  1      .4    1.1      1000    1.7   0        1500    1
</CsScore>
</CsoundSynthesizer>
