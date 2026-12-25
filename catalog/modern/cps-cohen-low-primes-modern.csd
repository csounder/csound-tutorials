<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-cohen-low-primes-modern.csd: Low Primes
// Lou Cohen. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0                          // derive seed for random numbers from system clock

// lowprimestables_03.txt -- transitions between held values have been made very short.
// ilen is the length of all tables
len:i = 32768
gtime@global:i = 655.36
// gitime init 60
// create table to be used to generate all control signals.
// This table is normalized (values range between -1 and +1)
gmaster@global:i = ftgen(0, 0, len, 7, -1.00, 1 + int(len * (0.12)), -1.00, 1 + int(len * (0.00)), -0.80, 1 + int(len * (0.17)), -0.80, 1 + int(len * (0.00)), -0.20, 1 + int(len * (0.12)), -0.20, 1 + int(len * (0.01)), 1.00, 1 + int(len * (0.13)), 1.00, 1 + int(len * (0.01)), 1.00, 1 + int(len * (0.01)), 1.00, 1 + int(len * (0.01)), 0.86, 1 + int(len * (0.01)), 0.88, 1 + int(len * (0.00)), 0.76, 1 + int(len * (0.01)), 0.79, 1 + int(len * (0.00)), 0.68, 1 + int(len * (0.01)), 0.71, 1 + int(len * (0.00)), 0.58, 1 + int(len * (0.01)), 0.62, 1 + int(len * (0.00)), 0.49, 1 + int(len * (0.01)), 0.54, 1 + int(len * (0.02)), 0.20, 1 + int(len * (0.09)), 0.20, 1 + int(len * (0.01)), 0.15, 1 + int(len * (0.01)), 0.18, 1 + int(len * (0.01)), 0.04, 1 + int(len * (0.01)), 0.10, 1 + int(len * (0.01)), -0.09, 1 + int(len * (0.01)), -0.03, 1 + int(len * (0.01)), -0.24, 1 + int(len * (0.01)), -0.19, 1 + int(len * (0.01)), -0.39, 1 + int(len * (0.01)), -0.33, 1 + int(len * (0.02)), -0.60, 1 + int(len * (0.12)), -0.60, 1 + int(len * (0.06)), -1.00)

gmasterINV@global:i = ftgen(0, 0, len, 7, 1.00, 1 + int(len * (0.12)), 1.00, 1 + int(len * (0.01)), 0.80, 1 + int(len * (0.16)), 0.80, 1 + int(len * (0.01)), 0.20, 1 + int(len * (0.12)), 0.20, 1 + int(len * (0.01)), -1.00, 1 + int(len * (0.13)), -1.00, 1 + int(len * (0.01)), -0.92, 1 + int(len * (0.01)), -0.94, 1 + int(len * (0.00)), -0.86, 1 + int(len * (0.01)), -0.89, 1 + int(len * (0.00)), -0.77, 1 + int(len * (0.01)), -0.79, 1 + int(len * (0.00)), -0.68, 1 + int(len * (0.01)), -0.71, 1 + int(len * (0.00)), -0.58, 1 + int(len * (0.01)), -0.63, 1 + int(len * (0.00)), -0.49, 1 + int(len * (0.01)), -0.53, 1 + int(len * (0.02)), -0.20, 1 + int(len * (0.09)), -0.20, 1 + int(len * (0.01)), -0.14, 1 + int(len * (0.01)), -0.18, 1 + int(len * (0.01)), -0.04, 1 + int(len * (0.01)), -0.10, 1 + int(len * (0.01)), 0.09, 1 + int(len * (0.01)), 0.03, 1 + int(len * (0.01)), 0.23, 1 + int(len * (0.01)), 0.20, 1 + int(len * (0.01)), 0.38, 1 + int(len * (0.01)), 0.33, 1 + int(len * (0.02)), 0.60, 1 + int(len * (0.12)), 0.60, 1 + int(len * (0.06)), 1.00)

gmasterRETR@global:i = ftgen(0, 0, len, 7, -1.00, 1 + int(len * (0.06)), -0.60, 1 + int(len * (0.11)), -0.60, 1 + int(len * (0.02)), -0.33, 1 + int(len * (0.01)), -0.38, 1 + int(len * (0.01)), -0.21, 1 + int(len * (0.01)), -0.23, 1 + int(len * (0.01)), -0.05, 1 + int(len * (0.01)), -0.07, 1 + int(len * (0.01)), 0.10, 1 + int(len * (0.01)), 0.05, 1 + int(len * (0.01)), 0.18, 1 + int(len * (0.01)), 0.16, 1 + int(len * (0.01)), 0.20, 1 + int(len * (0.08)), 0.20, 1 + int(len * (0.02)), 0.54, 1 + int(len * (0.01)), 0.51, 1 + int(len * (0.00)), 0.63, 1 + int(len * (0.01)), 0.61, 1 + int(len * (0.01)), 0.73, 1 + int(len * (0.01)), 0.80, 1 + int(len * (0.01)), 0.70, 1 + int(len * (0.00)), 0.90, 1 + int(len * (0.00)), 0.75, 1 + int(len * (0.01)), 0.87, 1 + int(len * (0.01)), 0.95, 1 + int(len * (0.01)), 0.91, 1 + int(len * (0.01)), 1.00, 1 + int(len * (0.12)), 1.00, 1 + int(len * (0.01)), -0.20, 1 + int(len * (0.11)), -0.20, 1 + int(len * (0.01)), -0.80, 1 + int(len * (0.16)), -0.80, 1 + int(len * (0.01)), -1.00, 1 + int(len * (0.11)), -1.00)

gmasterCANCR@global:i = ftgen(0, 0, len, 7, 1.00, 1 + int(len * (0.06)), 0.60, 1 + int(len * (0.12)), 0.60, 1 + int(len * (0.02)), 0.34, 1 + int(len * (0.01)), 0.40, 1 + int(len * (0.01)), 0.20, 1 + int(len * (0.01)), 0.25, 1 + int(len * (0.01)), 0.05, 1 + int(len * (0.01)), 0.11, 1 + int(len * (0.01)), -0.09, 1 + int(len * (0.01)), -0.02, 1 + int(len * (0.01)), -0.17, 1 + int(len * (0.01)), -0.14, 1 + int(len * (0.01)), -0.20, 1 + int(len * (0.07)), -0.20, 1 + int(len * (0.03)), -0.54, 1 + int(len * (0.00)), -0.52, 1 + int(len * (0.01)), -0.64, 1 + int(len * (0.01)), -0.61, 1 + int(len * (0.01)), -0.71, 1 + int(len * (0.01)), -0.68, 1 + int(len * (0.00)), -0.79, 1 + int(len * (0.01)), -0.76, 1 + int(len * (0.00)), -0.88, 1 + int(len * (0.01)), -0.86, 1 + int(len * (0.00)), -0.96, 1 + int(len * (0.01)), -1.00, 1 + int(len * (0.13)), -1.00, 1 + int(len * (0.01)), 0.20, 1 + int(len * (0.12)), 0.20, 1 + int(len * (0.01)), 0.80, 1 + int(len * (0.16)), 0.80, 1 + int(len * (0.01)), 1.00, 1 + int(len * (0.12)), 1.00)

gsinewave@global:i = ftgen(0, 0, 131073, 9, 1, 1, 0) // single sine tone

gout@global:a init 0            // final sound
instr 1999                      // the end
  event_i "e", 0, 180
endin

instr 1                         // fires up an instrument that runs for the entire time of the composition
  trig:k init 1
  if (trig == 1) then
  event "i", 5, 0, gtime        // p3 here determines the length of the composition
  event "i", 1000, 0, gtime     // start instrument for post-processing and output
  trig = 0
  endif
endin

instr 5                         // counts the time and fires up an instrument each onset-time
  // runs for the entire time of the composition.
  // identify the numbers assigned to each f-table

  // ilen is the length of all tables
  len:i = 32768
  // P3 is the duration of the composition (and also the duration of this instrument.)

  // Orchestra requires the following global variables:

  // overall shape
  // travels between -1 and 1 to be compatible with other control signals
  goverallshape@global:k = linseg:k(-1, p3 / 2, 1, p3 / 2, -1) // rises to maximum at half-way point, then down
  // onsets
  // Express rate of playing notes in hz. It gets converted to onsets in seconds below.
  // hz of zero is illegal.
  // Onset min and max, expressed as hz
  minonsethz:i = 1.5625         // slowest onset rate
  maxonsethz:i = 25             // fastest onset rate
  // Instantaneous onset rate is determined from ionsethztable, a table which
  // delivers its values over time. The values range from -1 to +1 and are then scaled
  // to range from iminonsethz to iminonsethz.
  // The rate at which it the table is traversed determines
  // how rapidly the instantaneous onset rate varies. The rate itself is variable and is
  // expressed in cycles per composition.
  // The minimum and maximum table traversal rates are specified by
  // icyclesonsethzmin and icyclesonsethzmax.
  cyclesonsethzmin:i = 7        // minimum cycle rate through onset range
  cyclesonsethzmax:i = 61       // maximum cycle rate through onset range
  // The rate at which the table traversal rate changes is determined by a table
  // (by default: gkoverallshape) which
  // is traversed once per composition, and delivers values from -1 to +1. These values
  // are scaled to range from icyclesonsethzmin to icyclesonsethzmax.
  onsethztable:i = gmasterINV
  onsethztablephase:i = 0       // phase of table (starting position in wave table, 0 to 1)
  // onset randomness
  // Spread (uniform random variation) of randomly generated onsets is the range as a
  // fraction of the current onset value. The values of the spread are taken from ionsethzspreadtable
  // which delivers values from -1 to +1. These are then scaled to the range of
  // iminonsetspread to imaxonsetspread. The rate at which the table is traversed is determined by
  // icyclesonsetspread, which specified the number of traversals during the composition.
  // The starting position is determined by ionsethzspreadtablephase, a fraction ranging from 0 to 1.
  minonsetspread:i = 0
  maxonsetspread:i = 1
  cyclesonsetspread:i = 5
  onsethzspreadtable:i = gmasterINV
  onsethzspreadtablephase:i = 0
  // central duration
  // Duration min/max, in seconds
  mindur:i = 0.0025
  maxdur:i = 0.64
  cyclesdur:i = 3
  durtable:i = gmasterCANCR
  durtablephase:i = 0
  // duration spread
  // Duration random spread min/max (as a fraction of the central duration)
  // of randomly generated durations around the central duration.
  // Thus if central duration is 1 second, and spread is 0.5, the
  // possible actual duration will be between 0.5 and 1.5 seconds.
  // If central duration is 1 and spread is 1.0, actual duration
  // will be between 0 and 2 seconds.
  // Spread greater than 1 will have duration of 0 as lower limit.
  mindurspread:i = 0
  maxdurspread:i = 0
  cyclesdurspread:i = 1
  durtablespread:i = gmaster
  durtablespreadphase:i = 0
  // amplitude - four parts:
  // AMPLITUDE LFO PERIOD, (period of LFO of global central value)
  // AMPLITUDE LFO AMOUNT, (amount of LFO of global central value)
  // CENTRAL AMPLITUDE (central value over course of composition)
  // AMPLITUDE ENVELOPE (rise and decay time as fraction of entire composition)
  // Period of oscillating amplitude, as a function of time
  // expressed in Hz
  // if gilfoglobalfreq = 0 is desired, set giuseglobalamplfo to 0,
  // else to 1
  minampglobalLFO:i = 0
  maxampglobalLFO:i = 1.5
  cyclesampglobalLFO:i = 1
  amptable:i = gmaster
  amptablephase:i = 0
  guseglobalamplfo@global:i = 0 // 0: no global LFO // 1: use global LFO

  // Amount of oscillating amplitude, expressed as a multiple of AMPLITUDE
  minampglobalLFOamt:i = 0
  maxampglobalLFOamt:i = 0
  cyclesampglobalLFOamt:i = 1
  globalLFOamttable:i = gmaster
  globalLFOamttablephase:i = 0
  // Amplitude expressed in fractions of 0dbfs (will be multiplied by 0dbfs below)
  minamp:i = 0.2
  maxamp:i = 0.2
  cyclesamp:i = 1
  amptable = gmaster
  amptablephase = 0
  // Amplitude global rise/decay (at beginning and end of composition)
  globalamprisefract:i = 0.01
  globalampdecayfract:i = 0.01

  // central frequency
  lowhz:i = 25                  // lowest frequency in entire composition
  hihz:i = 200                  // highest frequency in entire composition
  cycleshzmin:i = 1             // slowest cycle rate through hz wave table
  cycleshzmax:i = 4             // fastest cycle rate through hz wave table
  hztable:i = gmasterINV        // table identifier
  hztablephase:i = 0            // phase of table (where to start within the table)
  lowhztable:i = gmaster        // table to use for adjusting low end of hz range
  cycleslowhz:i = 1             // number of cycles through table in this composition
  lowhztablephase:i = 0         // phase (where to start in the table)
  hihztable:i = gmaster         // table to use for adjusting high end of hz range
  cycleshihz:i = 1
  hihztablephase:i = 0
  // frequency spread
  // spread is the range (as a multiple of central frequency) of
  // randomly generated frequencies
  // around the central frequency.
  // examples: 0: no spread; 1:octave above and below central
  // 0.059: half-step
  minhzspr:i = 0
  maxhzspr:i = 0.059
  hzspreadtable:i = gmaster
  hzspreadtablephase:i = 0
  cycleshzspr:i = 4
  // thickness
  // thick is the number of tones to be generated and played simultaneously.
  // number of tones will be nearest integer above "thick"
  minthick:i = 1
  maxthick:i = 7
  thicktable:i = gmaster
  thicktablephase:i = 0
  cyclesthick:i = 7
  // note LFO period
  // amplfoperiod is the period of an amplitude lfo to be applied to
  // to individual generated notes expressed in hz.
  // amplfoperiod = 0 produces an infinitely long period
  // if amplfoperiod = 0 is desired, set giuseamplfo to 0, else to 1
  // amplfoperiod = 1 produces a period of one cycle per second)
  minlfohz:i = 0.0
  maxlfohz:i = 5.0
  lfohztable:i = gmaster
  lfohztablephase:i = 0
  cycleslfohz:i = 1
  guseamplfo@global:i = 0       // 0: no note LFO // 1: use note LFO
  // envelope rise and decay
  // individual note amplitude envelope parameters: rise and decay
  // Expressed as a fraction of duration of the note.
  minrise:i = 0.1
  maxrise:i = 0.1
  cyclesrise:i = 1
  risetable:i = gmaster
  risetablephase:i = 0
  mindecay:i = 0.1
  maxdecay:i = 0.1
  cyclesdecay:i = 1
  decaytable:i = gmaster
  decaytablephase:i = 0

  // onsets
  // express rate of playing notes in hz. It gets converted to onsets in seconds below.
  // hz of zero is illegal.
  cyclesonsethzrange:i = cyclesonsethzmax - cyclesonsethzmin
  cyclesonsethzbase:k = goverallshape
  cyclesonsethz:k = cyclesonsethzmin + (((cyclesonsethzbase + 1) / 2) * (cyclesonsethzrange))
  // Convert master table to onset hz.
  onsethzrange:i = maxonsethz - minonsethz
  onsethzbase:k = oscili:k(1, cyclesonsethz / p3, onsethztable, onsethztablephase)
  gonsethz@global:k = minonsethz + (((onsethzbase + 1) / 2) * (onsethzrange))
  // printk 0.01, gkonsethz

  // onset randomness
  // Convert master table to onsethz randomness spread
  // spread of randomly generated onsets is the range as a
  // fraction of the current onset value
  // around the default onset of 0
  rangeonsetspread:i = (maxonsetspread - minonsetspread)
  onsetspreadbase:k = oscili:k(1, cyclesonsetspread / p3, onsethzspreadtable, onsethzspreadtablephase)
  gonsetspread@global:k = minonsetspread + ((onsetspreadbase + 1) / 2) * (rangeonsetspread)

  // central duration
  // dur is the duration of notes, in seconds
  basedur:i = maxdur
  if (mindur < maxdur) then
  basedur = mindur
  endif
  rangedur:i = abs(mindur - maxdur)
  durbase:k = oscili:k(1, cyclesdur / p3, durtable, durtablephase)
  gdur@global:k = basedur + ((durbase + 1) / 2) * (rangedur)

  // duration spread
  // spread is the range (as a fraction of the central duration)
  // of randomly generated durations around the central duration.
  // Thus if central duration is 1 second, and spread is 0.5, the
  // possible actual duration will be between 0.5 and 1.5 seconds.
  // If spread is 1.0, actual duration will be between 0 and 2 seconds.
  // Spread greater than 1 will have 0 as lower limit.
  rangedurspread:i = abs(maxdurspread - mindurspread)
  durspreadbase:k = oscili:k(1, cyclesdurspread / p3, durtablespread, durtablespreadphase)
  gdurspread@global:k = mindurspread + ((durspreadbase + 1) / 2) * (rangedurspread)

  // amplitude - three parts: amplitude LFO period, amplitude LFO amount, amplitude
  // Period of oscillating amplitude, as a function of time
  // expressed in Hz
  // if gilfoglobalfreq = 0 is desired, set giuseglobalamplfo to 0,
  // else to 1
  rangeampglobalLFO:i = abs(maxampglobalLFO - minampglobalLFO)
  // oscili below produces values between -1 and +1
  ampglobalLFObase:k = oscili:k(1, cyclesampglobalLFO / p3, amptable, amptablephase)
  gglobalLFOhz@global:k = minampglobalLFO + ((ampglobalLFObase + 1) / 2) * (rangeampglobalLFO)
  // printk 0.1,kglobalLFOhz

  // Amount of oscillating amplitude, expressed as a multiple of AMPLITUDE
  rangeampglobalLFOamt:i = abs(maxampglobalLFOamt - minampglobalLFOamt)
  ampglobalLFObaseamt:k = oscili:k(1, cyclesampglobalLFOamt / p3, globalLFOamttable, globalLFOamttablephase)
  gglobalLFOamt@global:k = minampglobalLFOamt + ((ampglobalLFObaseamt + 1) / 2) * (rangeampglobalLFOamt)

  // amplitude expressed in multiples of 0dbfs (will be multiplied by 0dbfs below)
  rangeamp:i = abs(maxamp - minamp)
  // produces values between -1 and +1
  ampbase:k = oscili:k(1, cyclesamp / p3, amptable, amptablephase)
  gamp@global:k = minamp + ((ampbase + 1) / 2) * (rangeamp)

  // global rise and decay envelope
  gglobalrisedecay@global:k = linen:k(1, globalamprisefract * p3, p3, globalampdecayfract * p3)
  // central frequency
  // Low and high limits of central frequency vary with time:
  // no. octaves between low and high limits
  // number of octaves between lowest and highest hz in entire composition
  octaves:i = (log(hihz / lowhz) / log(2))
  // approximate middle octave
  octavemiddle:i = int(octaves / 2) + 1
  lowoctave:i = 1               // lowest octave number
  lowhzfloor:i = lowhz          // lowest value for bottom of range
  // top value for bottom of range in any portion of composition
  lowhzceiling:i = lowhz * (2^octavemiddle)
  hihzfloor:i = lowhzceiling    // lowest value for top of range
  hihzceiling:i = hihz          // highest value for top of range
  // There could be overlaps between highest value of low range, and
  // lowest value of high range. Fix that with these "if" statements
  if (hihzfloor > hihzceiling) then
  hihzfloor = hihzceiling
  endif
  if (lowhzceiling > hihzfloor) then
  lowhzceiling = hihzfloor
  endif
  cycleshzrange:i = cycleshzmax - cycleshzmin
  cycleshzbase:k = goverallshape
  cycleshz:k = cycleshzmin + (((cycleshzbase + 1) / 2) * (cycleshzrange))
  // Calculate current hz floor (changes with time)
  lowhzrange:k = lowhzceiling - lowhzfloor
  lowcurrenthzbase:k = oscili:k(1, cycleslowhz / p3, lowhztable, lowhztablephase)
  lowcurrenthz:k = lowhzfloor + ((lowcurrenthzbase + 1) / 2 * lowhzrange)
  // Calculate current hz ceiling (changes with time)
  hihzrange:k = hihzceiling - hihzfloor
  hicurrenthzbase:k = oscili:k(1, cycleshihz / p3, hihztable, hihztablephase)
  hicurrenthz:k = hihzfloor + ((hicurrenthzbase + 1) / 2 * hihzrange)

  // Calculate current hz range, based on current floor and current ceiling
  rangehz:k = abs(hicurrenthz - lowcurrenthz)
  // produces values between -1 and +1
  hzbase:k = oscili:k(1, cycleshz / p3, hztable, hztablephase)
  gkhz@global:k = lowcurrenthz + ((hzbase + 1) / 2) * (rangehz)
  // printk 0.2, gkhz
  // frequency spread
  // spread is the range (as a multiple of central frequency) of
  // randomly generated frequencies
  // around the central frequency.
  // examples: 0: no spread; 1:octave above and below central
  // 0.059: half-step
  rangehzspr:i = abs(maxhzspr - minhzspr)
  // produces values between -1 and +1
  hzsprbase:k = oscili:k(1, cycleshzspr / p3, hzspreadtable, hzspreadtablephase)
  ghzspread@global:k = minhzspr + ((hzsprbase + 1) / 2) * (rangehzspr)

  // thickness
  // thick is the number of tones to be generated and played simultaneously.
  // number of tones will be nearest integer above "thick"
  rangethick:i = abs(maxthick - minthick)
  // produces values between -1 and +1
  thickbase:k = oscili:k(1, cyclesthick / p3, thicktable, thicktablephase)
  gthick@global:k = minthick + ((thickbase + 1) / 2) * (rangethick)

  // note LFO period
  // amplfoperiod is the period of an amplitude lfo to be applied to
  // to individual generated notes expressed in hz.
  // amplfoperiod = 0 produces an infinitely long period
  // if amplfoperiod = 0 is desired, set giuseamplfo to 0, else to 1
  // amplfoperiod = 1 produces a period of one cycle per second)
  rangelfohz:i = abs(maxlfohz - minlfohz)
  // produces values between -1 and +1
  lfohzbase:k = oscili:k(1, cycleslfohz / p3, lfohztable, lfohztablephase)
  gamplfoperiod@global:k = minlfohz + ((lfohzbase + 1) / 2) * (rangelfohz)

  // envelope rise and decay
  // individual note amplitude envelope parameters: rise and decay
  rangerise:i = abs(maxrise - minrise)
  // produces values between -1 and +1
  risebase:k = oscili:k(1, cyclesrise / p3, risetable, risetablephase)
  grisefract@global:k = minrise + ((risebase + 1) / 2) * (rangerise)

  rangedecay:i = abs(maxdecay - mindecay)
  // produces values between -1 and +1
  decaybase:k = oscili:k(1, cyclesdecay / p3, decaytable, decaytablephase)
  gdecayfract@global:k = mindecay + ((decaybase + 1) / 2) * (rangedecay)

jumppoint:

  gnextOnset@global:k init 0    // ensure first note plays at time = 0
  ggentime@global:k init 0      // initialize time to 0
  if (gonsethz <= 0) then
  gonsethz = 0.001
  endif
  gonset@global:k = 1 / gonsethz // convert onset hz to onset seconds
  // printk 2, gkonsethz
  // printk 2, gkdur, 8
  // printk 2, gkhz, 15
  // counts time in krate time intervals. 1/kr is in units of seconds,
  // so gkclock is in seconds.
  gclock@global:k init 0
  gclock = gclock + 1 / kr      // this is executed once each k-cycle
  // fires one or more notes when it's time to do so
  if (gclock >= ggentime) then
  // fire up instr 50, which in turn plays one or more notes
  event "i", 50, 0, 0.1, gdur, gkhz, gthick
  // event "i", 50, 0, 0.1, gkdur, gkhz2, gkthick
  ggentime = ggentime + gonset  // compute time for next onset
  endif
endin

// fires multiple notes
// p3 duration of this instrument (not important, it
// executes only at init time)
// p4 duration of notes to be fired
// p5 pitch (or central pitch) of notes to be fired
// p6 number of notes to be fired (should be an integer, could be zero)
instr 50                        // fires up multiple notes at onset-time
  trig:k init 0
  if (trig == 0) then
  hzcenter:k init p5
  thickness:k init p6
loop:
  // prints "\n at startloop\n"
  // printk 10,gkclock
  hzlimit:k init 750            // hz at which lower note starts to get louder
  if (thickness <= 0) kgoto endloop
  hz1:k = random:k(hzcenter * (1 - ghzspread), hzcenter * (1 + ghzspread))
  hz2:k = random:k(hzcenter * (1 - ghzspread), hzcenter * (1 + ghzspread))
  // if hz greater than hzlimit, make 2nd note much lower
  if (hz1 > hzlimit) then
  hz2 = hz2 / 5
  endif
  amp1:k = gamp / (p6)
  // printk 0.01, kamp1, 10
  amp2:k = amp1
  // if hz greater than hzlimit, make 2nd note increasingly louder
  if (hz1 > hzlimit) then
  amp2 = amp1 * ((hz1 - hzlimit) / hzlimit)
  endif
  onset:k = random:k(0, gonsetspread * gonset)
  durmax:k = p4 * (1 + gdurspread)
  durmin:k = p4 * (1 - gdurspread)
  if (durmin < 0) then
  durmin = 0
  endif
  dur:k = random:k(durmin, durmax)
  event "i", 100, onset, dur, hz1, amp1, gamplfoperiod, grisefract, gdecayfract, gmaster
  thickness = thickness - 1
  // prints "\n at endloop\n"
  kgoto loop
endloop:
  trig = 1
  endif
endin

// plays one note
// p3 duration
// p4 hz (pitch)
// p5 amplitude
// p6 period of lfo to be applied to amplitude
// p7 amplitude envelope rise fraction
// p8 amplitude envelope decay fraction
// p9 table number for waveform
instr 100                       // plays a single note
  // print p3
  // print p4
  // print p5
  // print p6
  // print p7
  // print p8
  // print p9
  // prints "\n note \n"
  // printk 0.5, gkclock
  env:k = linen:k(1, p3 * p7, p3, p3 * p8)
  if (guseamplfo == 1) then
  amplfo1:k = lfo:k(1, p6)
  amplfo:k = 1 - amplfo1
  res:a = oscil:a(amplfo * env * p5, p4, p9)
  endif
  if (guseamplfo != 1) then
  res = oscil:a(env * p5, p4, p9)
  endif
  gout = gout + res
endin

instr 1000                      // final processing of sound, and output
  if (guseglobalamplfo == 1) then
  globalLFOamp:k = oscili:k(1, gglobalLFOhz, gmaster)
  amp:k = gamp * 0dbfs * (1 - (globalLFOamp * gglobalLFOamt))
  endif
  if (guseglobalamplfo == 0) then
  amp = gamp * 0dbfs
  endif
  gout = gout * amp * gglobalrisedecay // apply global LFO
  outall gout * 2.4
  gout = 0
endin
</CsInstruments>
<CsScore>
i 1999 0 180  // stops after 180 seconds
// f1 0 131073   9 1 1 0     ;single sine tone

// run instrument 1 long enough to turn it on
i 1 0 1
</CsScore>
</CsoundSynthesizer>
