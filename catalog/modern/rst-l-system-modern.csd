<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-l-system-modern.csd: A Plant Writes a Melody
// Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// this is where we set the L-system rules
gS_output@global:S = "A"
gS_rule_A@global:S = "CA"
gS_rule_B@global:S = "A"
gS_rule_C@global:S = "BC"

// set note values for each of the symbols (A,B,C)
giNotes@global:i[] = fillarray:i(60, 63, 65)

// this opcode will use L-system rules to rewrite a global string variable
// we will use the underscore character ("_") to signify a new generation in the L-system
// the opcode has no inputs or outputs, it will only operate on the global string
opcode LSYS():void
  last_:i = strrindex(gS_output, "_")    // find the last occurence of the "_" character
  S_input:S = strsub(gS_output, last_ + 1, -1) // our input string is the part ofter the last underscore
  gS_output = strcat(gS_output, "_")     // then we append an underscore to the global string to show that we are now writing a new generation to the string
  while strlen(S_input) > 0 do           // we will consume the input string one by one character, continue until the string is empty
  S_char:S = strsub(S_input, 0, 1)       // get the first character in the string
  S_input = strsub(S_input, 1, -1)       // the rest of the string (minus the first character)
  if strcmp(S_char, "A") == 0 then       // if the character matches the symbol "A" ...
  gS_output = strcat(gS_output, gS_rule_A) // ...concatenate the contents of rule A to the global string
  elseif strcmp(S_char, "B") == 0 then   // same as above, for the symbol "B"
  gS_output = strcat(gS_output, gS_rule_B)
  elseif strcmp(S_char, "C") == 0 then   // same as above, for the symbol "C"
  gS_output = strcat(gS_output, gS_rule_C)
  endif
  od
endop

// Lsys string rewriting
instr 1
  // we want to optionally be able to initialize the global string (when starting the first event, the "root" of the tree")
  if p4 != 0 then                        // if p4 contains a symbol, initialize the string, otherwise leave it as it is
  gS_output = strget(p4)
  endif
  gen:i = p5                             // keep track of which generation we are currently processing
  maxgen:i = p6                          // set the maximum number of generations that we will process
  LSYS                                   // call the LSYS user defined opcode, rewriting the global string gS_outout
  gen += 1                               // increment the generation counter
  if gen < maxgen then                   // if we have not yet processed the desired number of generations...
  event_i "i", p1, 0, 1, 0, gen, maxgen  // ... the instrument calls itself (with the incremented generation counter)
  endif
endin

// read global string and make notes
instr 2
  itempo:i = p4
  trig:k = metro(itempo)
  S_input:S = strcat(".", gS_output)     // For arcane reasons, we need to add an extra symbol to the start of the string
  // This is because the k-rate string opcodes on the next few lines run both at init time and at k-time
  // .. thus the very first symbol in the string will be eaten at init pass
  print_enable:k init 0                  // this is used to disable printing the "String empty" message at init time
  special:k = 0                          // special treatment each time we have a new generation
  if trig > 0 then                       // when the metronome ticks...
  if strlenk(S_input) > 0 then           // we will consume the input string one by one character, continue until the string is empty
  S_char:S = strsubk(S_input, 0, 1)      // get the first character in the string
  S_input = strsubk(S_input, 1, -1)      // the rest of the string (minus the first character)
  if strcmpk(S_char, "A") == 0 then      // if the character matches the symbol "A" ...
  note:k = giNotes[0]                    // read the note number from the global array
  elseif strcmpk(S_char, "B") == 0 then
  note = giNotes[1]
  elseif strcmpk(S_char, "C") == 0 then
  note = giNotes[2]
  elseif strcmpk(S_char, "_") == 0 then  // if the character matches the symbol "_" ...
  special = 1                            // we can do something special to set each generation apart from the others
  endif
  if special != 1 then                   // in this example, we use a pause between each generation
  amp:k = -5
  ipan:i = 0.5
  dur:k = 1 / itempo
  event "i", 51, 0, dur, amp, note, ipan // create note event
  endif
  else                                   // this happens if the string has been completely consumed
  print_enable = 1
  S_message:S = "INFO: String empty, stopping instrument"
  event "e", 0, 1, 0                     // add event to tell Csound the score is now over, so we can exit Csound (one second later)
  turnoff2 p1, 4, 0                      // instrument turns off itself
  endif
  endif
endin

// tone instr
instr 51
  iamp:i = ampdbfs(p4)
  cps:i = cpsmidinn(p5)
  ipan:i = p6

  Attack:i = 0.005
  Decay:i = 0.05
  Sustain:i = 0.3
  iRelease:i = 0.01
  amp:a = madsr:a(Attack, Decay, Sustain, iRelease)

  a1:a = oscili:a(iamp, cps)
  aL:a = a1 * sqrt(1 - ipan) * amp
  aR:a = a1 * sqrt(ipan) * amp
  outs aL, aR
endin
</CsInstruments>
<CsScore>
// Lsystem generator
//  startsymbol first_generation  max_generations
i 1 0 1 "A" 1 7

// read the global string and make note events
//  p4 =  tempo
i 2 1  40 4

e
</CsScore>
</CsoundSynthesizer>
