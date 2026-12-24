<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-two-table-morph-modern.csd: Another Wave for Every Key
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// create three GEN10 function tables
gi1@global:i = ftgen(0, 0, 1024, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1) // buzzy
gi2@global:i = ftgen(0, 0, 1024, 10, 1, 0, 1 / 2, 0, 1 / 4, 0, 1 / 8) // square wave-ish
gi3@global:i = ftgen(0, 0, 1024, 10, 1)           // sine

// table that contains a list of the table numbers of the GEN10 tables created above
gtabs@global:i = ftgen(0, 0, 4, -2, gi1, gi2, gi3, gi3)

// map midi notes to indices
gmap@global:i = ftgen(0, 0, 128, -27, 0, 0, 36, 0, 60, 1, 84, 2, 128, 2)

opcode ftmorfi(index:i, tabs:i, morftab:i):void
  // input parmeters
  // derive table numbers for the two tables between which to morph
  tab1:i = table:i(int(index), tabs)              // lower table
  tab2:i = table:i(int(index) + 1, tabs)          // upper table
  len:i = ftlen(morftab)                          // derive length of table into which the morph will be written
  // gain values for the two tables
  gain1:i = 1 - frac(index)                       // lower
  gain2:i = frac(index)                           // upper
  // create morphed table
  tableimix morftab, 0, len, tab1, 0, gain1, tab2, 0, gain2
endop

instr 1                                           // CALL ftmorphi UDO AND CREATE AN AUDIO OSCILLATOR
  note:i = p4
  index:i = table:i(note, gmap)                   // read index value (range 0 - 2) from index map
  morftab:i = ftgentmp(0, 0, 1024, 10, 1)         // create morphed table for this note only
  ftmorfi index, gtabs, morftab                   // call udo
  a1:a = poscil:a(0.2, cpsmidinn(note), morftab)  // audio oscillator that uses the morphed table
  outall a1                                       // send audio to output
endin

instr 2                                           // print a message to the terminal

endin
</CsInstruments>
<CsScore>
i 2 0 0  // PRINT A MESSAGE TO THE TERMINAL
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
