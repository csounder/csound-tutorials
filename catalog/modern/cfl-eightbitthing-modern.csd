<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-eightbitthing-modern.csd: Eight Bit Thing
// Unknown author. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

instr 1
  setksmps 1
  kt:k init 0
  av:a init 0

  sel:k init 0
  sel_:k init 0    // select, 0 to 1
  sel = sel_
  sel = scale(sel, 9, 0)
  sel = int(sel)

  if sel == 0 then
  pattern:a = kt * ((kt >> 12|kt >> 8)&63&kt >> 4)
  elseif sel == 1 then
  pattern = ((-kt&4095) * (255 * kt * (kt&kt >> 13)) >> 12) + (127&kt * (234&kt >> 8&kt >> 3) >> (3&kt >> 14))
  elseif sel == 2 then
  pattern = (kt * (kt >> 5|kt >> 8)) >> (kt >> 16)
  elseif sel == 3 then
  pattern = kt * ((kt >> 9|kt >> 13)&25&kt >> 6)
  elseif sel == 4 then
  pattern = kt * (kt >> 11&kt >> 8&123&kt >> 3)
  elseif sel == 5 then
  pattern = kt * (kt >> ((kt >> 9|kt >> 8))&63&kt >> 4)
  elseif sel == 6 then
  pattern = (kt >> 6|kt|kt >> (kt >> 16)) * 10 + ((kt >> 11)&7)
  elseif sel == 7 then
  pattern = (av >> 1) + (av >> 4) + kt * (((kt >> 16)|(kt >> 6))&(69&(kt >> 9)))
  elseif sel == 8 then
  pattern = kt * 5&(kt >> 7)|kt * 3&(kt * 4 >> 10)
  elseif sel == 9 then
  pattern = (kt >> 7|kt|kt >> 6) * 10 + 4 * (kt&kt >> 13|kt >> 6)
  endif

  av = (pattern)&255
  src:a = (av << 7) / 32768
  flt:a = butlp(src, 3500)
  sig:a = dcblock(flt)

  speed_:k init 0  // speed, 0 to 1
  kspeed:k = speed_
  kspeed = scale(kspeed, 30000, 3000)

  ispeed:i = p4
  ispeed = (ispeed - 48) / 12
  ispeed = ispeed * 27000 + 3000

  trig:k = metro(kspeed)
  if trig == 1 then
  kt = kt + 1
  endif

  outs sig * 0.23, sig * 0.23

endin
</CsInstruments>
<CsScore>
// i1 0 36000

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
