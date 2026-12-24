<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-clariguide-modern.csd: Waveguide Clarinet with a Growl
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 7, 0, 124, 1, 800, 0)
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 800, 1, 124, 0)
Tab3@global:i = ftgen(3, 0, 1024, 10, 1)
Tab4@global:i = ftgen(4, 0, 1024, 10, 1, 1, 1, 1, 1, 1)

instr 1                                   // waveguide clarinet

  // interesting points in the extended csound implementation:
  // the "AM" factor for ipmax = 10 takes small values like .005 - .02.
  // if the value is small (.005) then the reed takes more time to respond
  // to the mouth pressure.  for values bigger than .03 strange things happen.
  // i will assume that they are multiphonics or some overflow of air.
  // if "ipmax" is lowered then these numbers change.  "ipmax" does not need
  // values much bigger than 10 since overflow and feedback show up.
  // "AM" and" "ipmax" determine reed stiffness and embrochure  ( how tight
  // the reed is pressed by the player).
  // "idamp" according to my acoustics book should be between 1400HZ to 2000HZ.
  // 1000HZ sounds fine to me!
  // for some reason pitch is in the wrong octave.  i try to bring it up by
  // multiplying it by 2 but i thing it's still off.
  // "agrowl" is a simple simulation of the growling sax players do to get
  // multiphonics.  if "agrowl" is used with "AM" equal to .03 and a low
  // cuttof frequency for the bell i get a harmonic.
  // in mit's csound implementation the instrument behaves and sounds much different.
  // the harmonic trick does not work and the cutoff frequency sounds good at 1800HZ.

  // init section

  damp:i = 1000                           // Determines brightness of clarinet
  ipitch:i = 4 * cpspch(p4)               // Pitch (Something's wrong here! But it works)
  pmax:i = 10                             // Max mouth pressure
  vol:i = 0.0305                          // Bring to audible level factor
  pbp:a init 0                            // Init the returning pressure wave

  // control section

  apm:a = linseg:a(0, p3 / 2, pmax, p3 / 2, 0) // Mouth pressure

  am:a = a(0.01)                          // Embrochure/reed stiffness factor

  krand:k = rand:k(1)                     // Random element
  krand = port(krand, 1 / kr)
  apm = apm - (krand * pmax) / 10

  kvs:k = line:k(0, p3, 1)                // Simple time varying vibrato
  kpitch:k = oscil:k(kvs * 50, kvs * 5, 3)
  kpitch = ipitch - kpitch + krand * 50
  growl:a = oscil:a(apm, 100, 4)          // Growling
  apm = apm + growl

  // agrowl  soundin    4,0,4      ; Resonating a Soundfile
  // apm     =   agrowl

  // waveguide starts here

  // The ugly variable names mean:

  // apdp:     Closed reed pressure drop
  // apbp, apbm:    Traveling pressure waves
  // atr:     Reed responce to pressure
  // abell:     Pressure wave at bell
  // arefl:     Reflected pressure wave at bell
  // aout:     Output from bell

  pdp:a = 2 * pbp - apm
  atr:a = 1 - am * (pdp - pmax)
  // atr     reed   apdp, ipmax, am    ; My reed opcode (not used now)
  pbm:a = apm / 2 + atr * pdp / 2         // Start from reed

  // MIT CSOUND IMPLEMENTATION (no vibrato and pitch bends)

  // abell    delay   apbm, .5/ipitch        ; Go to bell
  // arefl    tone    -abell, idamp         ; Damp/reflect on bell
  // aout     atone   abell, idamp         ; Get out of bell
  // apbp     delay   arefl, .5/ipitch        ; Go back to reed

  // extended csound implementation

  bell:a = vdelay(pbm, 500 / kpitch, 1000) // Go to bell
  refl:a = butterlp(-bell, damp)          // Damp/reflect on bell
  aout:a = butterhp(bell, damp)           // Get out of bell
  pbp = vdelay(refl, 500 / kpitch, 1000)  // Go back to reed

  outs aout * vol, aout * vol             // Give it to me!
endin

// Hi! Mike. This is my Csound implementation of the clarinet waveguide.  Some of the
// opcodes I use are mine.  vdelay is my variable delay, it takes time in sec/1000
// its last argument is max time.  Butterlp/hp are lo/hi-pass Butterworths.  It is
// setup now to run in MIT's Csound but is doesn't work and sound as well.  You'll notice
// that I don't use any tricky math to get the reed moving.  I got most of it from
// J. Smith's STAN-M-39 report.  If you don't have it you should get it, since he explains
// most of the tricky parts.  It is a 1987 paper so he is not as secretive about waveguides
// as he is now.  For the Csound implementation the lookup table might be useless since
// it has to be huge and computing it in real time is not so slow.  The equation is:

// {   1, for hd <= hdc
// reed( hd) = {
// {   1 - m * ( hd - hdc), for hd > hdc

// m and hdc correspond to embrochoure and reed stiffness
// hd is the pressure difference corresponding to the reed closure
// This is a simple and fast implementation for C.  My Csound implementation does not
// use this exactly, because I can't have if-then on audio rate.  The reason you got into
// all the strange math might be that you are using velocity, force or energy density
// waves, or that you have a more exact reed simulation.  This formula is an aproximation
// since it does not include bernoulli's force or some other not so significant factors.
// I'd like to see what you have.  You can also find some reed equations in the winter
// 92 computer music journal.  I also have a few things on lip simulation for brass.

// I hope I helped!
// Paris.
// ps. I'm also getting ready the bowed string and brass model.
</CsInstruments>
<CsScore>
i 1 0 4 9.00
</CsScore>
</CsoundSynthesizer>
