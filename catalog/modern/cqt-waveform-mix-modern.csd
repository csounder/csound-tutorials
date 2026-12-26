<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-waveform-mix-modern.csd: Mix of Five Waveforms
// Joachim Heintz. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// WAVEFORM MIX
// example for CsoundQt
// written by joachim heintz
// feb 2010 / oct 2012

          opcode    SinesToSSTI, i, pooo
// produces the waveforms saw (iwf=1, which is also the default), square (iwf=2), triangle (3), impulse (4) by the addition of inparts sinusoides (default = 10) and returns the result in a function table of itabsiz length (must be a power-of-2 or a power-of-2 plus 1, the default is 1024 points) with number ifno (default = 0 which means the number is given automatically)
iwf, inparts, itabsiz, ifno xin
inparts   =         (inparts == 0 ? 10 : inparts)
itabsiz   =         (itabsiz == 0 ? 1024 : itabsiz)
iftemp    ftgen     0, 0, -(inparts * 3), -2, 0       // temp ftab for writing the str-pna-phas vals
indx      =         1
loop:
          if iwf == 1 then                            // saw = 1, -1/2, 1/3, -1/4, ... as strength of partials
          tabw_i    1/(indx % 2 ==  0 ? -indx : indx), (indx-1)*3, iftemp // writes strength of partial
          tabw_i    indx, (indx-1)*3+1, iftemp        // writes partial number
          elseif iwf == 2 then                        // square = 1, 1/3, 1/5, ... for odd partials
          tabw_i    1/(indx*2-1), (indx-1)*3, iftemp  // writes strength of partial
          tabw_i    indx*2-1, (indx-1)*3+1, iftemp    // writes partial number
          elseif iwf == 3 then                        // triangle = 1, -1/9, 1/25, -1/49, 1/81, ... for odd partials
ieven     =         indx % 2                          // 0 = even index, 1 = odd index
istr      =         (ieven == 0 ? -1/(indx*2-1)^2 : 1/(indx*2-1)^2) // results in 1, -1/9, 1/25, ...
          tabw_i    istr, (indx-1)*3, iftemp          // writes strength of partial
          tabw_i    indx*2-1, (indx-1)*3+1, iftemp    // writes partial number
          elseif iwf == 4 then                        // impulse = 1, 1, 1, ... for all partials
          tabw_i    1, (indx-1)*3, iftemp             // writes strength of partial (always 1)
          tabw_i    indx, (indx-1)*3+1, iftemp        // writes partial number
          endif

          loop_le   indx, 1, inparts, loop

iftout    ftgen     ifno, 0, itabsiz, 34, iftemp, inparts, 1 // write table with GEN34
          ftfree    iftemp, 0                         // remove iftemp
          xout      iftout
          endop

          opcode    ShowLED_a, 0, Sakkk
// Shows an audio signal in an outvalue channel. You can choose to show the value in dB or in raw amplitudes.
// ;Input:
// Soutchan: string with the name of the outvalue channel
// asig: audio signal which is to displayed
// kdispfreq: refresh frequency (Hz)
// kdb: 1 = show in dB, 0 = show in raw amplitudes (both in the range 0-1)
// kdbrange: if idb=1: how many db-steps are shown (e.g. if 36 you will not see anything from a signal below -36 dB)
Soutchan, asig, kdispfreq, kdb, kdbrange xin
kdispval  max_k     asig, kdispfreq, 1
          if kdb != 0 then
kdb       =         dbfsamp(kdispval)
kval      =         (kdbrange + kdb) / kdbrange
          else
kval      =         kdispval
          endif

          endop

          opcode    ShowOver_a, 0, Sakk
// Shows if the incoming audio signal was more than 1 and stays there for some time
// ;Input:
// Soutchan: string with the name of the outvalue channel
// asig: audio signal which is to displayed
// kdispfreq: refresh frequency (Hz)
// khold: time in seconds to "hold the red light"
Soutchan, asig, kdispfreq, khold xin
kon       init      0
ktim      times
kstart    init      0
kend      init      0
khold     =         (khold < .01 ? .01 : khold)       // avoiding too short hold times
kmax      max_k     asig, kdispfreq, 1
          if kon == 0 && kmax > 1 then
kstart    =         ktim
kend      =         kstart + khold

kon       =         1
          endif
          if kon == 1 && ktim > kend then

kon       =         0
          endif
          endop

          instr     1                                 // RECEIVE GUI INPUT AND GENERATE WAVEFORMS
iftlen    =         4097                              // length of a function table with the shape of a waveform
// GENERATE SINE WAVEFORM
giftsin   ftgen     1, 0, iftlen, 10, 1
// RECEIVE NUMBER OF PARTIALS FOR SAW, SQUARE, TRIANGLE AN IMPULSE
knp_saw   init      4                                 // Np: Saw, 1 to 60
knp_squ   init      4                                 // Np: Square, 1 to 60
knp_tri   init      4                                 // Np: Triangle, 1 to 60
knp_imp   init      4                                 // Np: Impulse, 1 to 60

// LOOK IF AN OF THIS VALUES HAS CHANGED
knewsaw   changed   knp_saw
knewsqu   changed   knp_squ
knewtri   changed   knp_tri
knewimp   changed   knp_imp

// IF YES GO AGAIN TO THE "new" BLOCK AND RECALCULATE THE WAVEFORMS
          if knewsaw == 1 then
          reinit    newsaw
          endif
          if knewsqu == 1 then
          reinit    newsqu
          endif
          if knewtri == 1 then
          reinit    newtri
          endif
          if knewimp == 1 then
          reinit    newimp
          endif
// CALCULATION OF SAW, SQUARE, TRIANGLE AN IMPULSE ACCORDING TO THE DESIRED NUMBER OF PARTIALS
newsaw:
inp_saw   =         i(knp_saw)
giftsaw   SinesToSSTI 1, inp_saw, iftlen, 2
          event_i   "i", "ShowTables", 0, 1
          rireturn
newsqu:
inp_squ   =         i(knp_squ)
giftsqu   SinesToSSTI 2, inp_squ, iftlen, 3
          event_i   "i", "ShowTables", 0, 1
          rireturn
newtri:
inp_tri   =         i(knp_tri)
gifttri   SinesToSSTI 3, inp_tri, iftlen, 4
          event_i   "i", "ShowTables", 0, 1
          rireturn
newimp:
inp_imp   =         i(knp_imp)
giftimp   SinesToSSTI 4, inp_imp, iftlen, 5
          event_i   "i", "ShowTables", 0, 1
          rireturn

// RECEIVE RELATIVE AMPLITUDES, AND MASTER VOLUME FROM THE GUI
gkamp_sin =         0.32258100                        // Amplitude: Sine, 0 to 1
gkamp_saw =         0.32258100                        // Amplitude: Saw, 0 to 1
gkamp_squ =         0.32258100                        // Amplitude: Square, 0 to 1
gkamp_tri =         0.32258100                        // Amplitude: Triangle, 0 to 1
gkamp_imp =         0.32258100                        // Amplitude: Impulse, 0 to 1
gk_vol    =         1.26061                           // Volume, 0 to 2
// SMOOTH AMPLTUDE CHANGES
gkamp_sin port      gkamp_sin, .1
gkamp_saw port      gkamp_saw, .1
gkamp_squ port      gkamp_squ, .1
gkamp_tri port      gkamp_tri, .1
gkamp_imp port      gkamp_imp, .1
gk_vol    port      gk_vol, .1
          endin

          instr     2                                 // PLAY ONE NOTE
// GENERATE THE FIVE AUDIO SIGNALS
asin      poscil    (p5/127*0dbfs), cpsmidinn(p4), giftsin
asaw      poscil    (p5/127*0dbfs), cpsmidinn(p4), giftsaw
asqu      poscil    (p5/127*0dbfs), cpsmidinn(p4), giftsqu
atri      poscil    (p5/127*0dbfs), cpsmidinn(p4), gifttri
aimp      poscil    (p5/127*0dbfs), cpsmidinn(p4), giftimp
// MIX THEM, APPLY A SIMPLE ENVELOPE AND SEND THE MIX OUT
amix      sum       asin*gkamp_sin, asaw*gkamp_saw, asqu*gkamp_squ, atri*gkamp_tri, aimp*gkamp_imp
kenv      linsegr   0, .1, 1, p3-.1, 1, .1, 0         // simple envelope
aenv      =         amix*kenv*gk_vol                  // apply alo master volume
          outs      aenv*.23, aenv*.23
          endin

          instr     3                                 // SHOW THE SUM OF ALL SINGLE NOTES TO SEE CLIPPING
aL, aR    monitor
kTrigDisp metro     10
          ShowLED_a "out", aL, kTrigDisp, 1, 50
          ShowOver_a "outover", aL, kTrigDisp, 1
          endin

          instr     ShowTables

          turnoff
          endin
</CsInstruments>
<CsScore>
i 1 0 14
i 3 0 14

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
