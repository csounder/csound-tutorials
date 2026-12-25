<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-cohen-low-primes.csd: Low Primes
; Lou Cohen. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0                     ; derive seed for random numbers from system clock

; lowprimestables_03.txt -- transitions between held values have been made very short.
; ilen is the length of all tables
ilen      init      32768
gitime    init      655.36
; gitime init 60
; create table to be used to generate all control signals.
; This table is normalized (values range between -1 and +1)
gimaster  ftgen     0, 0, ilen, 7, -1.00, 1+int(ilen*( 0.12 )), -1.00, 1+int(ilen*( 0.00 )), -0.80, \
                      1+int(ilen*( 0.17 )), -0.80, 1+int(ilen*( 0.00 )), -0.20, 1+int(ilen*( 0.12 )), -0.20, \
                      1+int(ilen*( 0.01 )), 1.00, 1+int(ilen*( 0.13 )), 1.00, 1+int(ilen*( 0.01 )), 1.00, \
                      1+int(ilen*( 0.01 )), 1.00, 1+int(ilen*( 0.01 )), 0.86, 1+int(ilen*( 0.01 )), 0.88, \
                      1+int(ilen*( 0.00 )), 0.76, 1+int(ilen*( 0.01 )), 0.79, 1+int(ilen*( 0.00 )), 0.68, \
                      1+int(ilen*( 0.01 )), 0.71, 1+int(ilen*( 0.00 )), 0.58, 1+int(ilen*( 0.01 )), 0.62, \
                      1+int(ilen*( 0.00 )), 0.49, 1+int(ilen*( 0.01 )), 0.54, 1+int(ilen*( 0.02 )), 0.20, \
                      1+int(ilen*( 0.09 )), 0.20, 1+int(ilen*( 0.01 )), 0.15, 1+int(ilen*( 0.01 )), 0.18, \
                      1+int(ilen*( 0.01 )), 0.04, 1+int(ilen*( 0.01 )), 0.10, 1+int(ilen*( 0.01 )), -0.09, \
                      1+int(ilen*( 0.01 )), -0.03, 1+int(ilen*( 0.01 )), -0.24, 1+int(ilen*( 0.01 )), -0.19, \
                      1+int(ilen*( 0.01 )), -0.39, 1+int(ilen*( 0.01 )), -0.33, 1+int(ilen*( 0.02 )), -0.60, \
                      1+int(ilen*( 0.12 )), -0.60, 1+int(ilen*( 0.06 )), -1.00

gimasterINV ftgen     0, 0, ilen, 7, 1.00, 1+int(ilen*( 0.12 )), 1.00, 1+int(ilen*( 0.01 )), 0.80, \
                      1+int(ilen*( 0.16 )), 0.80, 1+int(ilen*( 0.01 )), 0.20, 1+int(ilen*( 0.12 )), 0.20, \
                      1+int(ilen*( 0.01 )), -1.00, 1+int(ilen*( 0.13 )), -1.00, 1+int(ilen*( 0.01 )), -0.92, \
                      1+int(ilen*( 0.01 )), -0.94, 1+int(ilen*( 0.00 )), -0.86, 1+int(ilen*( 0.01 )), -0.89, \
                      1+int(ilen*( 0.00 )), -0.77, 1+int(ilen*( 0.01 )), -0.79, 1+int(ilen*( 0.00 )), -0.68, \
                      1+int(ilen*( 0.01 )), -0.71, 1+int(ilen*( 0.00 )), -0.58, 1+int(ilen*( 0.01 )), -0.63, \
                      1+int(ilen*( 0.00 )), -0.49, 1+int(ilen*( 0.01 )), -0.53, 1+int(ilen*( 0.02 )), -0.20, \
                      1+int(ilen*( 0.09 )), -0.20, 1+int(ilen*( 0.01 )), -0.14, 1+int(ilen*( 0.01 )), -0.18, \
                      1+int(ilen*( 0.01 )), -0.04, 1+int(ilen*( 0.01 )), -0.10, 1+int(ilen*( 0.01 )), 0.09, \
                      1+int(ilen*( 0.01 )), 0.03, 1+int(ilen*( 0.01 )), 0.23, 1+int(ilen*( 0.01 )), 0.20, \
                      1+int(ilen*( 0.01 )), 0.38, 1+int(ilen*( 0.01 )), 0.33, 1+int(ilen*( 0.02 )), 0.60, \
                      1+int(ilen*( 0.12 )), 0.60, 1+int(ilen*( 0.06 )), 1.00

gimasterRETR ftgen     0, 0, ilen, 7, -1.00, 1+int(ilen*( 0.06 )), -0.60, 1+int(ilen*( 0.11 )), -0.60, \
                      1+int(ilen*( 0.02 )), -0.33, 1+int(ilen*( 0.01 )), -0.38, 1+int(ilen*( 0.01 )), -0.21, \
                      1+int(ilen*( 0.01 )), -0.23, 1+int(ilen*( 0.01 )), -0.05, 1+int(ilen*( 0.01 )), -0.07, \
                      1+int(ilen*( 0.01 )), 0.10, 1+int(ilen*( 0.01 )), 0.05, 1+int(ilen*( 0.01 )), 0.18, \
                      1+int(ilen*( 0.01 )), 0.16, 1+int(ilen*( 0.01 )), 0.20, 1+int(ilen*( 0.08 )), 0.20, \
                      1+int(ilen*( 0.02 )), 0.54, 1+int(ilen*( 0.01 )), 0.51, 1+int(ilen*( 0.00 )), 0.63, \
                      1+int(ilen*( 0.01 )), 0.61, 1+int(ilen*( 0.01 )), 0.73, 1+int(ilen*( 0.01 )), 0.80, \
                      1+int(ilen*( 0.01 )), 0.70, 1+int(ilen*( 0.00 )), 0.90, 1+int(ilen*( 0.00 )), 0.75, \
                      1+int(ilen*( 0.01 )), 0.87, 1+int(ilen*( 0.01 )), 0.95, 1+int(ilen*( 0.01 )), 0.91, \
                      1+int(ilen*( 0.01 )), 1.00, 1+int(ilen*( 0.12 )), 1.00, 1+int(ilen*( 0.01 )), -0.20, \
                      1+int(ilen*( 0.11 )), -0.20, 1+int(ilen*( 0.01 )), -0.80, 1+int(ilen*( 0.16 )), -0.80, \
                      1+int(ilen*( 0.01 )), -1.00, 1+int(ilen*( 0.11 )), -1.00

gimasterCANCR ftgen     0, 0, ilen, 7, 1.00, 1+int(ilen*( 0.06 )), 0.60, 1+int(ilen*( 0.12 )), 0.60, \
                      1+int(ilen*( 0.02 )), 0.34, 1+int(ilen*( 0.01 )), 0.40, 1+int(ilen*( 0.01 )), 0.20, \
                      1+int(ilen*( 0.01 )), 0.25, 1+int(ilen*( 0.01 )), 0.05, 1+int(ilen*( 0.01 )), 0.11, \
                      1+int(ilen*( 0.01 )), -0.09, 1+int(ilen*( 0.01 )), -0.02, 1+int(ilen*( 0.01 )), -0.17, \
                      1+int(ilen*( 0.01 )), -0.14, 1+int(ilen*( 0.01 )), -0.20, 1+int(ilen*( 0.07 )), -0.20, \
                      1+int(ilen*( 0.03 )), -0.54, 1+int(ilen*( 0.00 )), -0.52, 1+int(ilen*( 0.01 )), -0.64, \
                      1+int(ilen*( 0.01 )), -0.61, 1+int(ilen*( 0.01 )), -0.71, 1+int(ilen*( 0.01 )), -0.68, \
                      1+int(ilen*( 0.00 )), -0.79, 1+int(ilen*( 0.01 )), -0.76, 1+int(ilen*( 0.00 )), -0.88, \
                      1+int(ilen*( 0.01 )), -0.86, 1+int(ilen*( 0.00 )), -0.96, 1+int(ilen*( 0.01 )), -1.00, \
                      1+int(ilen*( 0.13 )), -1.00, 1+int(ilen*( 0.01 )), 0.20, 1+int(ilen*( 0.12 )), 0.20, \
                      1+int(ilen*( 0.01 )), 0.80, 1+int(ilen*( 0.16 )), 0.80, 1+int(ilen*( 0.01 )), 1.00, \
                      1+int(ilen*( 0.12 )), 1.00

gisinewave ftgen     0, 0, 131073, 9, 1, 1, 0 ; single sine tone

gaout     init      0                     ; final sound
          instr     1999                  ; the end
          event_i   "e", 0, 180
          endin

          instr     1                     ; fires up an instrument that runs for the entire time of the composition
ktrig     init      1
          if(ktrig == 1) then
          event     "i", 5, 0, gitime     ; p3 here determines the length of the composition
          event     "i", 1000, 0, gitime  ; start instrument for post-processing and output
ktrig     =         0
          endif
          endin

          instr     5                     ; counts the time and fires up an instrument each onset-time
; runs for the entire time of the composition.
; identify the numbers assigned to each f-table

; ilen is the length of all tables
ilen      init      32768
; P3 is the duration of the composition (and also the duration of this instrument.)

; Orchestra requires the following global variables:

; OVERALL SHAPE
; travels between -1 and 1 to be compatible with other control signals
gkoverallshape linseg    -1, p3/2, 1, p3/2, -1 ; rises to maximum at half-way point, then down
; ONSETS
; Express rate of playing notes in hz. It gets converted to onsets in seconds below.
; hz of zero is illegal.
; Onset min and max, expressed as hz
iminonsethz init      1.5625              ; slowest onset rate
imaxonsethz init      25                  ; fastest onset rate
; Instantaneous onset rate is determined from ionsethztable, a table which
; delivers its values over time. The values range from -1 to +1 and are then scaled
; to range from iminonsethz to iminonsethz.
; The rate at which it the table is traversed determines
; how rapidly the instantaneous onset rate varies. The rate itself is variable and is
; expressed in cycles per composition.
; The minimum and maximum table traversal rates are specified by
; icyclesonsethzmin and icyclesonsethzmax.
icyclesonsethzmin init      7             ; minimum cycle rate through onset range
icyclesonsethzmax init      61            ; maximum cycle rate through onset range
; The rate at which the table traversal rate changes is determined by a table
; (by default: gkoverallshape) which
; is traversed once per composition, and delivers values from -1 to +1. These values
; are scaled to range from icyclesonsethzmin to icyclesonsethzmax.
ionsethztable init      gimasterINV
ionsethztablephase init      0            ; phase of table (starting position in wave table, 0 to 1)
; ONSET RANDOMNESS
; Spread (uniform random variation) of randomly generated onsets is the range as a
; fraction of the current onset value. The values of the spread are taken from ionsethzspreadtable
; which delivers values from -1 to +1. These are then scaled to the range of
; iminonsetspread to imaxonsetspread. The rate at which the table is traversed is determined by
; icyclesonsetspread, which specified the number of traversals during the composition.
; The starting position is determined by ionsethzspreadtablephase, a fraction ranging from 0 to 1.
iminonsetspread init      0
imaxonsetspread init      1
icyclesonsetspread init      5
ionsethzspreadtable init      gimasterINV
ionsethzspreadtablephase init      0
; CENTRAL DURATION
; Duration min/max, in seconds
imindur   init      0.0025
imaxdur   init      0.64
icyclesdur init      3
idurtable init      gimasterCANCR
idurtablephase init      0
; DURATION SPREAD
; Duration random spread min/max (as a fraction of the central duration)
; of randomly generated durations around the central duration.
; Thus if central duration is 1 second, and spread is 0.5, the
; possible actual duration will be between 0.5 and 1.5 seconds.
; If central duration is 1 and spread is 1.0, actual duration
; will be between 0 and 2 seconds.
; Spread greater than 1 will have duration of 0 as lower limit.
imindurspread init      0
imaxdurspread init      0
icyclesdurspread init      1
idurtablespread init      gimaster
idurtablespreadphase init      0
; AMPLITUDE - FOUR PARTS:
; AMPLITUDE LFO PERIOD, (period of LFO of global central value)
; AMPLITUDE LFO AMOUNT, (amount of LFO of global central value)
; CENTRAL AMPLITUDE (central value over course of composition)
; AMPLITUDE ENVELOPE (rise and decay time as fraction of entire composition)
; Period of oscillating amplitude, as a function of time
; expressed in Hz
; if gilfoglobalfreq = 0 is desired, set giuseglobalamplfo to 0,
; else to 1
iminampglobalLFO init      0
imaxampglobalLFO init      1.5
icyclesampglobalLFO init      1
iamptable init      gimaster
iamptablephase init      0
giuseglobalamplfo init      0             ; 0: no global LFO // 1: use global LFO

; Amount of oscillating amplitude, expressed as a multiple of AMPLITUDE
iminampglobalLFOamt init      0
imaxampglobalLFOamt init      0
icyclesampglobalLFOamt init      1
iglobalLFOamttable init      gimaster
iglobalLFOamttablephase init      0
; Amplitude expressed in fractions of 0dbfs (will be multiplied by 0dbfs below)
iminamp   init      0.2
imaxamp   init      0.2
icyclesamp init      1
iamptable init      gimaster
iamptablephase init      0
; Amplitude global rise/decay (at beginning and end of composition)
iglobalamprisefract init      0.01
iglobalampdecayfract init      0.01

; CENTRAL FREQUENCY
ilowhz    init      25                    ; lowest frequency in entire composition
ihihz     init      200                   ; highest frequency in entire composition
icycleshzmin init      1                  ; slowest cycle rate through hz wave table
icycleshzmax init      4                  ; fastest cycle rate through hz wave table
ihztable  init      gimasterINV           ; table identifier
ihztablephase init      0                 ; phase of table (where to start within the table)
ilowhztable init      gimaster            ; table to use for adjusting low end of hz range
icycleslowhz init      1                  ; number of cycles through table in this composition
ilowhztablephase init      0              ; phase (where to start in the table)
ihihztable init      gimaster             ; table to use for adjusting high end of hz range
icycleshihz init      1
ihihztablephase init      0
; FREQUENCY SPREAD
; spread is the range (as a multiple of central frequency) of
; randomly generated frequencies
; around the central frequency.
; examples: 0: no spread; 1:octave above and below central
; 0.059: half-step
iminhzspr init      0
imaxhzspr init      0.059
ihzspreadtable init      gimaster
ihzspreadtablephase init      0
icycleshzspr init      4
; THICKNESS
; thick is the number of tones to be generated and played simultaneously.
; number of tones will be nearest integer above "thick"
iminthick init      1
imaxthick init      7
ithicktable init      gimaster
ithicktablephase init      0
icyclesthick init      7
; NOTE LFO PERIOD
; amplfoperiod is the period of an amplitude lfo to be applied to
; to individual generated notes expressed in hz.
; amplfoperiod = 0 produces an infinitely long period
; if amplfoperiod = 0 is desired, set giuseamplfo to 0, else to 1
; amplfoperiod = 1 produces a period of one cycle per second)
iminlfohz init      0.0
imaxlfohz init      5.0
ilfohztable init      gimaster
ilfohztablephase init      0
icycleslfohz init      1
giuseamplfo init      0                   ; 0: no note LFO // 1: use note LFO
; ENVELOPE RISE AND DECAY
; individual note amplitude envelope parameters: rise and decay
; Expressed as a fraction of duration of the note.
iminrise  init      0.1
imaxrise  init      0.1
icyclesrise init      1
irisetable init      gimaster
irisetablephase init      0
imindecay init      0.1
imaxdecay init      0.1
icyclesdecay init      1
idecaytable init      gimaster
idecaytablephase init      0

; ONSETS
; express rate of playing notes in hz. It gets converted to onsets in seconds below.
; hz of zero is illegal.
icyclesonsethzrange init      icyclesonsethzmax - icyclesonsethzmin
kcyclesonsethzbase =         gkoverallshape
kcyclesonsethz =         icyclesonsethzmin+(((kcyclesonsethzbase+1)/2)*(icyclesonsethzrange))
; Convert master table to onset hz.
ionsethzrange init      imaxonsethz - iminonsethz
konsethzbase oscili    1, kcyclesonsethz/p3, ionsethztable, ionsethztablephase
gkonsethz =         iminonsethz + (((konsethzbase+1)/2) * (ionsethzrange) )
; printk 0.01, gkonsethz

; ONSET RANDOMNESS
; Convert master table to onsethz randomness spread
; spread of randomly generated onsets is the range as a
; fraction of the current onset value
; around the default onset of 0
irangeonsetspread =         (imaxonsetspread - iminonsetspread)
konsetspreadbase oscili    1, icyclesonsetspread/p3, ionsethzspreadtable, ionsethzspreadtablephase
gkonsetspread =         iminonsetspread + ((konsetspreadbase+1)/2) * (irangeonsetspread)

; CENTRAL DURATION
; dur is the duration of notes, in seconds
ibasedur  =         imaxdur
          if(imindur<imaxdur) then
ibasedur  =         imindur
          endif
irangedur =         abs(imindur-imaxdur)
kdurbase  oscili    1, icyclesdur/p3, idurtable, idurtablephase
gkdur     =         ibasedur + ((kdurbase+1)/2) * (irangedur)

; DURATION SPREAD
; spread is the range (as a fraction of the central duration)
; of randomly generated durations around the central duration.
; Thus if central duration is 1 second, and spread is 0.5, the
; possible actual duration will be between 0.5 and 1.5 seconds.
; If spread is 1.0, actual duration will be between 0 and 2 seconds.
; Spread greater than 1 will have 0 as lower limit.
irangedurspread =         abs(imaxdurspread-imindurspread)
kdurspreadbase oscili    1, icyclesdurspread/p3, idurtablespread, idurtablespreadphase
gkdurspread =         imindurspread + ((kdurspreadbase+1)/2) * (irangedurspread)

; AMPLITUDE - THREE PARTS: AMPLITUDE LFO PERIOD, AMPLITUDE LFO AMOUNT, AMPLITUDE
; Period of oscillating amplitude, as a function of time
; expressed in Hz
; if gilfoglobalfreq = 0 is desired, set giuseglobalamplfo to 0,
; else to 1
irangeampglobalLFO =         abs(imaxampglobalLFO-iminampglobalLFO)
; oscili below produces values between -1 and +1
kampglobalLFObase oscili    1, icyclesampglobalLFO/p3, iamptable, iamptablephase
gkglobalLFOhz =         iminampglobalLFO + ((kampglobalLFObase+1)/2) * (irangeampglobalLFO)
; printk 0.1,kglobalLFOhz

; Amount of oscillating amplitude, expressed as a multiple of AMPLITUDE
irangeampglobalLFOamt =         abs(imaxampglobalLFOamt-iminampglobalLFOamt)
kampglobalLFObaseamt oscili    1, icyclesampglobalLFOamt/p3, iglobalLFOamttable, iglobalLFOamttablephase
gkglobalLFOamt =         iminampglobalLFOamt + ((kampglobalLFObaseamt+1)/2) * (irangeampglobalLFOamt)

; amplitude expressed in multiples of 0dbfs (will be multiplied by 0dbfs below)
irangeamp =         abs(imaxamp-iminamp)
; produces values between -1 and +1
kampbase  oscili    1, icyclesamp/p3, iamptable, iamptablephase
gkamp     =         iminamp + ((kampbase+1)/2) * (irangeamp)

; global rise and decay envelope
gkglobalrisedecay linen     1, iglobalamprisefract*p3, p3, iglobalampdecayfract*p3
; CENTRAL FREQUENCY
; Low and high limits of central frequency vary with time:
; no. octaves between low and high limits
; number of octaves between lowest and highest hz in entire composition
ioctaves  init      ( log(ihihz/ilowhz) / log(2) )
; approximate middle octave
ioctavemiddle init      int(ioctaves/2) + 1
ilowoctave init      1                    ; lowest octave number
ilowhzfloor init      ilowhz              ; lowest value for bottom of range
; top value for bottom of range in any portion of composition
ilowhzceiling init      ilowhz * (2^ioctavemiddle)
ihihzfloor init      ilowhzceiling        ; lowest value for top of range
ihihzceiling init      ihihz              ; highest value for top of range
; There could be overlaps between highest value of low range, and
; lowest value of high range. Fix that with these "if" statements
          if(ihihzfloor>ihihzceiling) then
ihihzfloor =         ihihzceiling
          endif
          if(ilowhzceiling>ihihzfloor) then
ilowhzceiling =         ihihzfloor
          endif
icycleshzrange init      icycleshzmax - icycleshzmin
kcycleshzbase =         gkoverallshape
kcycleshz =         icycleshzmin+(((kcycleshzbase+1)/2)*(icycleshzrange))
; Calculate current hz floor (changes with time)
klowhzrange =         ilowhzceiling - ilowhzfloor
klowcurrenthzbase oscili    1, icycleslowhz/p3, ilowhztable, ilowhztablephase
klowcurrenthz =         ilowhzfloor + ((klowcurrenthzbase+1)/2 * klowhzrange)
; Calculate current hz ceiling (changes with time)
khihzrange =         ihihzceiling - ihihzfloor
khicurrenthzbase oscili    1, icycleshihz/p3, ihihztable, ihihztablephase
khicurrenthz =         ihihzfloor + ((khicurrenthzbase+1)/2 * khihzrange)

; Calculate current hz range, based on current floor and current ceiling
krangehz  =         abs(khicurrenthz-klowcurrenthz)
; produces values between -1 and +1
khzbase   oscili    1, kcycleshz/p3, ihztable, ihztablephase
gkhz      =         klowcurrenthz + ((khzbase+1)/2) * (krangehz)
; printk 0.2, gkhz
; FREQUENCY SPREAD
; spread is the range (as a multiple of central frequency) of
; randomly generated frequencies
; around the central frequency.
; examples: 0: no spread; 1:octave above and below central
; 0.059: half-step
irangehzspr =         abs(imaxhzspr-iminhzspr)
; produces values between -1 and +1
khzsprbase oscili    1, icycleshzspr/p3, ihzspreadtable, ihzspreadtablephase
gkhzspread =         iminhzspr + ((khzsprbase+1)/2) * (irangehzspr)

; THICKNESS
; thick is the number of tones to be generated and played simultaneously.
; number of tones will be nearest integer above "thick"
irangethick =         abs(imaxthick-iminthick)
; produces values between -1 and +1
kthickbase oscili    1, icyclesthick/p3, ithicktable, ithicktablephase
gkthick   =         iminthick + ((kthickbase+1)/2) * (irangethick)

; NOTE LFO PERIOD
; amplfoperiod is the period of an amplitude lfo to be applied to
; to individual generated notes expressed in hz.
; amplfoperiod = 0 produces an infinitely long period
; if amplfoperiod = 0 is desired, set giuseamplfo to 0, else to 1
; amplfoperiod = 1 produces a period of one cycle per second)
irangelfohz =         abs(imaxlfohz-iminlfohz)
; produces values between -1 and +1
klfohzbase oscili    1, icycleslfohz/p3, ilfohztable, ilfohztablephase
gkamplfoperiod =         iminlfohz + ((klfohzbase+1)/2) * (irangelfohz)

; ENVELOPE RISE AND DECAY
; individual note amplitude envelope parameters: rise and decay
irangerise =         abs(imaxrise-iminrise)
; produces values between -1 and +1
krisebase oscili    1, icyclesrise/p3, irisetable, irisetablephase
gkrisefract =         iminrise + ((krisebase+1)/2) * (irangerise)

irangedecay =         abs(imaxdecay-imindecay)
; produces values between -1 and +1
kdecaybase oscili    1, icyclesdecay/p3, idecaytable, idecaytablephase
gkdecayfract =         imindecay+ ((kdecaybase+1)/2) * (irangedecay)

jumppoint:

gknextOnset init      0                   ; ensure first note plays at time = 0
gkgentime init      0                     ; initialize time to 0
          if(gkonsethz<=0) then
gkonsethz =         0.001
          endif
gkonset   =         1/gkonsethz           ; convert onset hz to onset seconds
; printk 2, gkonsethz
; printk 2, gkdur, 8
; printk 2, gkhz, 15
; counts time in krate time intervals. 1/kr is in units of seconds,
; so gkclock is in seconds.
gkclock   init      0
gkclock   =         gkclock + 1/kr        ; this is executed once each k-cycle
; fires one or more notes when it's time to do so
          if(gkclock >= gkgentime) then
; fire up instr 50, which in turn plays one or more notes
          event     "i", 50, 0, 0.1, gkdur, gkhz, gkthick
; event "i", 50, 0, 0.1, gkdur, gkhz2, gkthick
gkgentime =         gkgentime + gkonset   ; compute time for next onset
          endif
          endin

; fires multiple notes
; p3 duration of this instrument (not important, it
; executes only at init time)
; p4 duration of notes to be fired
; p5 pitch (or central pitch) of notes to be fired
; p6 number of notes to be fired (should be an integer, could be zero)
          instr     50                    ; fires up multiple notes at onset-time
ktrig     init      0
          if(ktrig == 0) then
khzcenter init      p5
kthickness init      p6
loop:
; prints "\n at startloop\n"
; printk 10,gkclock
khzlimit  init      750                   ; hz at which lower note starts to get louder
          if(kthickness <= 0) kgoto endloop
khz1      random    khzcenter*(1-gkhzspread), khzcenter*(1+ gkhzspread)
khz2      random    khzcenter*(1-gkhzspread), khzcenter*(1+ gkhzspread)
; if hz greater than hzlimit, make 2nd note much lower
          if(khz1> khzlimit) then
khz2      =         khz2/5
          endif
kamp1     =         gkamp/(p6)
; printk 0.01, kamp1, 10
kamp2     =         kamp1
; if hz greater than hzlimit, make 2nd note increasingly louder
          if(khz1> khzlimit) then
kamp2     =         kamp1 * ( (khz1-khzlimit)/khzlimit )
          endif
konset    random    0, gkonsetspread*gkonset
kdurmax   =         p4 * (1+gkdurspread)
kdurmin   =         p4 * (1-gkdurspread)
          if (kdurmin < 0) then
kdurmin   =         0
          endif
kdur      random    kdurmin, kdurmax
          event     "i", 100, konset, kdur, khz1, kamp1, gkamplfoperiod, gkrisefract, gkdecayfract, gimaster
kthickness =         kthickness - 1
; prints "\n at endloop\n"
          kgoto loop
endloop:
ktrig     =         1
          endif
          endin

; plays one note
; p3 duration
; p4 hz (pitch)
; p5 amplitude
; p6 period of lfo to be applied to amplitude
; p7 amplitude envelope rise fraction
; p8 amplitude envelope decay fraction
; p9 table number for waveform
          instr     100                   ; plays a single note
; print p3
; print p4
; print p5
; print p6
; print p7
; print p8
; print p9
; prints "\n note \n"
; printk 0.5, gkclock
kenv      linen     1, p3*p7, p3, p3*p8
          if(giuseamplfo==1) then
kamplfo1  lfo       1, p6
kamplfo   =         1-kamplfo1
ares      oscil     kamplfo * kenv * p5, p4, p9
          endif
          if(giuseamplfo!=1) then
ares      oscil     kenv*p5, p4, p9
          endif
gaout     =         gaout + ares
          endin

          instr     1000                  ; final processing of sound, and output
          if(giuseglobalamplfo == 1) then
kglobalLFOamp oscili    1, gkglobalLFOhz, gimaster
kamp      =         gkamp * 0dbfs * (1-(kglobalLFOamp * gkglobalLFOamt))
          endif
          if(giuseglobalamplfo == 0) then
kamp      =         gkamp * 0dbfs
          endif
gaout     =         gaout * kamp * gkglobalrisedecay ; apply global LFO
          outall    gaout*2.4
gaout     =         0
          endin
</CsInstruments>
<CsScore>
i 1999 0 180  ; stops after 180 seconds
; f1 0 131073   9 1 1 0     ;single sine tone

; run instrument 1 long enough to turn it on
i 1 0 1
</CsScore>
</CsoundSynthesizer>
