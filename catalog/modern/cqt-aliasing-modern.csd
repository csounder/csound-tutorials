<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-aliasing-modern.csd: What Aliasing Sounds Like
// Unknown author. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 10, 1)
Tab2@global:i = ftgen(2, 0, 256, 10, 1)
Tab3@global:i = ftgen(3, 0, 512, 10, 1)
Tab4@global:i = ftgen(4, 0, 1024, 10, 1)
Tab5@global:i = ftgen(5, 0, 2048, 10, 1)
Tab6@global:i = ftgen(6, 0, 128, 7, 1, 64, 1, 0, -1, 64, -1)
Tab7@global:i = ftgen(7, 0, 2048, 7, 1, 1024, 1, 0, -1, 1024, -1)
Tab8@global:i = ftgen(8, 0, 128, 7, 1, 128, -1)
Tab9@global:i = ftgen(9, 0, 2048, 7, 1, 2048, -1)

chn_k "family", 1
chn_k "freq", 1
chn_k "graph_index", 2
chn_k "lvl", 1
chn_k "table", 1
chn_k "type", 1
chn_k "vco2type", 1

instr 1
  freq:k init 457.2  // freq
  lvl:k init 0.09    // lvl
  family:k init 0    // family
  type:k init 2      // type
  vco2type:k init 1  // vco2type
  ktable:k init 8    // table
  trig:k = changed(ktable, vco2type)
  if trig == 1 then
  reinit contin
  endif
  itable:i = 0

contin:
  if family == 0 then
  itable = i(ktable) + 1
  if type == 0 then
  aout:a = oscil:a(lvl, freq, itable)
  elseif type == 1 then
  aout = oscili:a(lvl, freq, itable)
  elseif type == 2 then
  aout = oscil3:a(lvl, freq, itable)
  endif
  elseif family == 1 then
  vcomode:i = (i(vco2type) == 0 ? 0 : 10)
  aout = vco2(lvl, freq, vcomode)
  endif
  rireturn

  chnset 9, "graph_index"
  outs aout * 8.4, aout * 8.4
endin
</CsInstruments>
<CsScore>
i 1 0 36
e
</CsScore>
</CsoundSynthesizer>
