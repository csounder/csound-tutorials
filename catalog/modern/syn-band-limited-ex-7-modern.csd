<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-band-limited-ex-7-modern.csd: Band Limits 7: Five or Ten Partials
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// low resolution sawtooth wave
i_:i = ftgen(300, 0, 256, 7, 1, 256, -1)

pna:i = 1
stra:i = 1
pnb:i = 2
strb:i = 1 / 2
pnc:i = 3
strc:i = 1 / 3
pnd:i = 4
strd:i = 1 / 4
pne:i = 5
stre:i = 1 / 5
pnf:i = 6
strf:i = 1 / 6
png:i = 7
strg:i = 1 / 7
pnh:i = 8
strh:i = 1 / 8
pni:i = 9
stri:i = 1 / 9
pnj:i = 10
strj:i = 1 / 10
pnk:i = 11
strk:i = 1 / 11
pnl:i = 12
strl:i = 1 / 12
pnm:i = 13
strm:i = 1 / 13
pnn:i = 14
strn:i = 1 / 14
pno:i = 15
stro:i = 1 / 15
pnp:i = 16
strp:i = 1 / 16

// creating our own sawtooth specifying only certain partials and strengths
i_ = ftgen(400, 0, 256, -19, pna, stra, 0, 0, pnb, strb, 0, 0, pnc, strc, 0, 0, pnd, strd, 0, 0, pne, stre, 0, 0, pnf, strf, 0, 0, png, strg, 0, 0, pnh, strh, 0, 0, pni, stri, 0, 0, pnj, 0, 0, 0, pnk, 0, 0, 0, pnl, 0, 0, 0, pnm, 0, 0, 0, pnn, 0, 0, 0, pno, 0, 0, 0, pnp, 0, 0, 0)

instr 1

  a2:a = oscil:a(p4, p5, p6)

  filt1:a = butterhp(a2, 990)
  filt2:a = butterhp(filt1, 990)

  outall filt2
endin
</CsInstruments>
<CsScore>
i 1 0 2 .519 1000 300
i 1 3 2 .415 1000 400

e
</CsScore>
</CsoundSynthesizer>
