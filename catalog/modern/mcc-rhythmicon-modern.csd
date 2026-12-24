<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-rhythmicon-modern.csd: The Rhythmicon
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// value display boxes    width | height | x |  y

// min   |    max | exp | type |    disp   | width | height | x | y
grate@global:k init 0.5     // Fundemental Rate, 0.1 to 2
gfund@global:k init 50      // Fundemental Pitch, 20 to 2000
ggain@global:k init 0.3     // Gain, 0 to 1
gdur@global:k init 1        // Note Duration, 0.1 to 3
grefl@global:k init 0.6     // Pluck Reflection, 0.001 to 0.999
gVCOres@global:k init 0.1   // VCO Resonance, 0 to 1
gVCOcf@global:k init 8000   // VCO Cutoff, 100 to 10000

// counters        min | max | STEP1 | STEP2 | type | width | height | x  | y  | opcode
gStartNote@global:k init 59 // Starting Note (MIDI), 0 to 127

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
gvoice@global:k init 0
gwave@global:k init 0

// general_text_settings   size | font |  align | red | green | blue

// text boxes     type | font | size | width | height | x |  y

ix:i = 10
width:i = 50
height:i = 100
iy:i = 350
type:i = 2

// FLlabel isize, ifont, ialign, ired, igreen, iblue

// switches                                 on | off | type |  width | height   | x | y  | opcode | ins | starttim | dur | p4
gkC@global:k init 0         // 1
ix = ix + width
gkD@global:k init 0         // 3
ix = ix + width
gkE@global:k init 0         // 5
ix = ix + width
gkF@global:k init 0         // 6
ix = ix + width
gkG@global:k init 0         // 8
ix = ix + width
gkA@global:k init 0         // 10
ix = ix + width
gkB@global:k init 0         // 12
ix = ix + width
gkC2@global:k init 0        // 13
ix = ix + width
gkD2@global:k init 0        // 15

ix = 35
iy = iy - height

// FLlabel isize, ifont, ialign, ired, igreen, iblue

gCsh@global:k init 0        // 2
ix = ix + width
gDsh@global:k init 0        // 4
ix = ix + width
ix = ix + width
gFsh@global:k init 0        // 7
ix = ix + width
gGsh@global:k init 0        // 9
ix = ix + width
gAsh@global:k init 0        // 11
ix = ix + width
ix = ix + width
gCsh2@global:k init 0       // 14
ix = ix + width
gDsh2@global:k init 0       // 16

// initialize valuators

// instructions and info panel

// FLlabel isize, ifont, ialign, ired, igreen, iblue

// text boxes            type | font | size | width | height | x | y

gsine@global:i = ftgen(0, 0, 131072, 10, 1)

instr 1                     // MIDI
  num:i = p4                // read in MIDI note number
  StartNote:i = i(gStartNote) // starting note for the rhythmicon
  if num <= StartNote then  // if a note below the starting note is played...
  turnoff                   // ...it will be ignored and this instrument will be turned off
  endif                     // end of conditional branching
  num = num - StartNote     // CREATE A NEW VALUE FOR inum. I.E. COUNTING BEGINS AT RHYTHMICON START NOTE FROM 1
  rate:k = grate * num      // rate is a product of rhythmicon note count and 'rate' slider
  ktrigger:k = metro(rate)  // generate a metronome trigger for this note
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num // schedule note pulse (instr 30)
endin

// define a macro for an fltk triggered note

// create instruments 11-26 using a macro expansion of 'fltk_note' with arguments
instr 11
  if gkC=0 then
  turnoff
  endif
  num:i = p4
  rate:k = grate * num
  ktrigger:k = metro(rate)
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num
endin

instr 12
  if gCsh=0 then
  turnoff
  endif
  num:i = p4
  rate:k = grate * num
  ktrigger:k = metro(rate)
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num
endin

instr 13
  if gkD=0 then
  turnoff
  endif
  num:i = p4
  rate:k = grate * num
  ktrigger:k = metro(rate)
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num
endin

instr 14
  if gDsh=0 then
  turnoff
  endif
  num:i = p4
  rate:k = grate * num
  ktrigger:k = metro(rate)
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num
endin

instr 15
  if gkE=0 then
  turnoff
  endif
  num:i = p4
  rate:k = grate * num
  ktrigger:k = metro(rate)
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num
endin

instr 16
  if gkF=0 then
  turnoff
  endif
  num:i = p4
  rate:k = grate * num
  ktrigger:k = metro(rate)
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num
endin

instr 17
  if gFsh=0 then
  turnoff
  endif
  num:i = p4
  rate:k = grate * num
  ktrigger:k = metro(rate)
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num
endin

instr 18
  if gkG=0 then
  turnoff
  endif
  num:i = p4
  rate:k = grate * num
  ktrigger:k = metro(rate)
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num
endin

instr 19
  if gGsh=0 then
  turnoff
  endif
  num:i = p4
  rate:k = grate * num
  ktrigger:k = metro(rate)
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num
endin

instr 20
  if gkA=0 then
  turnoff
  endif
  num:i = p4
  rate:k = grate * num
  ktrigger:k = metro(rate)
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num
endin

instr 21
  if gAsh=0 then
  turnoff
  endif
  num:i = p4
  rate:k = grate * num
  ktrigger:k = metro(rate)
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num
endin

instr 22
  if gkB=0 then
  turnoff
  endif
  num:i = p4
  rate:k = grate * num
  ktrigger:k = metro(rate)
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num
endin

instr 23
  if gkC2=0 then
  turnoff
  endif
  num:i = p4
  rate:k = grate * num
  ktrigger:k = metro(rate)
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num
endin

instr 24
  if gCsh2=0 then
  turnoff
  endif
  num:i = p4
  rate:k = grate * num
  ktrigger:k = metro(rate)
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num
endin

instr 25
  if gkD2=0 then
  turnoff
  endif
  num:i = p4
  rate:k = grate * num
  ktrigger:k = metro(rate)
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num
endin

instr 26
  if gDsh2=0 then
  turnoff
  endif
  num:i = p4
  rate:k = grate * num
  ktrigger:k = metro(rate)
  schedkwhen ktrigger, 0, 0, 30, 0, gdur, gfund * num
endin

instr 30                    // sound producing instrument
  env:a = linseg:a(0, 0.005, 1, p3 - 0.005, 0) // amplitude envelope
  pick:i = 0.1              // pick-up position
  plk:i = random:i(0.85, 0.98) // pluck position
  amp:i = 1                 // amplitude

  if gvoice=0 then
  sig:a = wgpluck2(plk, 1, p4, pick, grefl) // plucked string physical model
  sig = sig * env * ggain   // scale audio signal using amplitude envelope and output gain slider
  elseif gvoice=1 then
  sig = vco(env * i(ggain), p4, i(gwave) + 1, 0.5, gsine)
  kcf:k = expon:k(i(gVCOcf), p3, 20)
  sig = moogvcf(sig, kcf, gVCOres)
  endif
  outs sig, sig             // send audio to outputs
endin
</CsInstruments>
<CsScore>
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
