<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gen02-sequence.csd: GEN02: Eight Notes in a Table
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     0, 0, 4096, 10, 1

; tables for note numbers, velocities and speeds **gentable and ftgen seems unreliable at the moment. Tables created in score instead.
; ginotes  ftgen 1,0, 8,-2, 48,50,46,48,54,53,51,42
; giamps  ftgen 2,0, 8,-2, 0.8 ,0.37,0.4 ,0.7 ,0.4 ,0.8 ,0.45,0.5
; gispeeds ftgen 3,0, 8,-2, 2,2,2,1,1,2,1,1

; function table numbers (tables created in score)
ginotes   =         1
giamps    =         2
gispeeds  =         3

; UDOs
          opcode    scale_i, i, iii                   ; i-rate version of the 'scale' opcode
ival, imax, imin xin
ival      =         (ival*(imax-imin))+imin
          xout      ival
          endop

          opcode    FreqShifter, a, aki               ; frequency shifter
ain, kfshift, ifn xin                                 ; READ IN INPUT ARGUMENTS
areal, aimag hilbert   ain                            ; HILBERT OPCODE OUTPUTS TWO PHASE SHIFTED SIGNALS, EACH 90 OUT OF PHASE WITH EACH OTHER
asin      oscili    1, kfshift, ifn, 0
acos      oscili    1, kfshift, ifn, 0.25
; RING MODULATE EACH SIGNAL USING THE QUADRATURE OSCILLATORS AS MODULATORS
amod1     =         areal * acos
amod2     =         aimag * asin
; UPSHIFTING OUTPUT
aFS       =         (amod1 - amod2)
          xout      aFS                               ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

          instr     1                                 ; play note sequence
gktempo   init      150                               ; Tempo, 10 to 500
kstop     init      0                                 ; stop
gkspeed   init      1                                 ; initialise speed value (may be changed later in instrument 3)
gkdir     chnget    "dir"
gindx     init      0                                 ; initialise index to the start of the sequence
ginotecount init      0                               ; initialise note counter (counts all the notes that have occured without wrapping)
ktrig     metro     (gktempo*gkspeed)/60              ; metronome
          schedkwhen ktrig*(1-kstop), 0, 0, 2, 0, -1  ; trigger instr 2
          endin

          instr     2
inote     table     gindx, ginotes                    ; read note number from table (range: 0 - 1)
inote     =         int(inote)
gknote    init      inote                             ; set global krate variable for note number
iamp      table     gindx, giamps                     ; read amplitude from table (range: 0 - 1)
gkamp     init      iamp                              ; set global krate variable for amplitude
ispeed    table     gindx, gispeeds                   ; read speed from table (range: 0 - 1)
ispeed    limit     ispeed, 1, 4
ispeed    =         int(ispeed)
gkspeed   init      ispeed                            ; set global krate variable for speed
idur      =         1                                 ; Duration, 0.1 to 4
gkcf      expseg    inote+(60*iamp), idur, inote, 1, inote ; create filter cutoff envelope
kfilt     init      0                                 ; Filter, -4 to 4
gkcf      limit     cpsmidinn(gkcf+(12*kfilt)), 20, 20000 ; convert envelope from note number to CPS, shift up or down and limit to prevent out of range values

ibwd      =         0                                 ; Bwd, 0 to 1: off | on
ifwdbwd   =         1                                 ; Fwd./bwd, 0 to 1: off | on
ifwd      =         0                                 ; Fwd, 0 to 1: off | on
irnd      =         0                                 ; Random, 0 to 1: off | on
ifreeze   =         0                                 ; Freeze, 0 to 1: off | on
istop     =         0                                 ; stop, 0 to 1: off | on
          if ibwd==1 then
idir      =         3
          elseif ifwdbwd==1 then
idir      =         2
          elseif ifwd==1 then
idir      =         1
          elseif irnd==1 then
idir      =         (int(random:i(0, 2))*2)+1

          elseif ifreeze==1 then
idir      =         0
          elseif istop==1 then
idir      =         0
          endif

; MOVE AND PRINT SCRUBBER HIGHLIGHTER
iScrubPos =         5 + (gindx*50)                    ; derive x-position
Smsg      sprintf   "pos(%d, 5)", iScrubPos           ; create message string
          chnset    Smsg, "ScrubberID"                ; send new position to widget

; SHIFT INDEX FOR NEXT NOTE
          if(idir==1) then                            ; FWD
ginotecount =         ginotecount+1                   ; increment note index
gindx     wrap      ginotecount, 0, ftlen(ginotes)    ; wrap out of range values
gindx     =         int(gindx)
          elseif(idir==2) then                        ; FWD/BWD
ginotecount =         ginotecount+1                   ; increment note index
gindx     mirror    ginotecount, 0, ftlen(ginotes)-1  ; mirror out of range values
gindx     =         int(gindx)
          elseif(idir==3) then                        ; BWD
ginotecount =         ginotecount-1                   ; decrement note index
gindx     wrap      ginotecount, -0.5, ftlen(ginotes)-0.5 ; wrap out of range values
gindx     =         int(gindx)
          endif
          endin

          instr     3
kres      init      0.7                               ; Resonance, 0 to 0.99
klev      init      0.5                               ; Level, 0 to 1
kecho     init      0.3                               ; Echo, 0 to 1
krpts     init      0.4                               ; Repeats, 0 to 1
kfshift   init      0                                 ; Harmonic, 0 to 32
kporttime linseg    0, 0.001, 1                       ; portamento time ramps up quickly from zero, holds at '1'
knote     portk     gknote, kporttime*0.001           ; portamento smoothing to note number changes
kcf       portk     gkcf, kporttime*0.001             ; portamento smoothing to filter cutoff frequency (prevents clicks resulting from discontinuities)
kamp      portk     gkamp, kporttime                  ; portamento smoothing to amplitude (prevents clicks resulting from discontinuities)
a1        vco2      gkamp*klev, cpsmidinn(knote), 0, 0.5 ; VCO audio signal generator
a1        moogladder a1, kcf, kres                    ; moogladder lowpass filter
a1        FreqShifter a1, cpsmidinn(knote)*kfshift*0.5, gisine ; frequency shift applied to audio signal (using a UDO: see above). Frequency is a function of note number of the sequence and the on-screen control 'harm.'
idry      ftgen     0, 0, 1024, 7, 1, 512, 1, 512, 0  ; table used to shape amplitude control of the 'dry' signal level
kdry      table     kecho, idry, 1                    ; read 'dry' signal level
aR        =         a1 * klev * kdry                  ; scale audio signal with 'Level' and 'Echo' controls
aL        delay     aR, 0.002                         ; slightly delay audio signal (used to create a stereo effect)
          outs      aL*5.7, aR*5.7                    ; send audio to outputs (left channel slightly delayed)

; DELAY EFFECT
ktime     init      3                                 ; Time, 0 to 7
itimes    ftgen     0, 0, 8, -2, 0.25, 0.5, 0.75, 1, 1.25, 1.5, 1.75, 2 ; table of delay time multipliers
kmult     table     ktime, itimes                     ; read delay time multiplier
ktempo    portk     gktempo, kporttime                ; long portamento smoothing to changes in tempo
kmult     portk     kmult, kporttime*0.001            ; very short portamento smoothing to changes to delay time using the 'Time' widget
kdeltim   =         (60/ktempo)*kmult                 ; calculate delay time
adeltim   interp    kdeltim                           ; convert to a-rate with interpolation
abuf      delayr    (60*2)/10                         ; create an audio delay buffer
atapL     deltapi   adeltim                           ; tap delay buffer
          delayw    (aL*kecho)+(atapL*krpts)          ; write audio into delay buffer. Add in a bit of feedback
abuf      delayr    (60*2)/10                         ; create an audio delay buffer
atapR     deltapi   adeltim                           ; tap delay buffer
          delayw    (aR*kecho)+(atapR*krpts)          ; write audio into delay buffer. Add in a bit of feedback
          outs      atapL*5.7, atapR*5.7              ; send audio to outputs (right channel slightly delayed)
          endin
</CsInstruments>
<CsScore>
; tables for note numbers, velocities and speeds
f 1 0 8 -2 48 50 46 48 54 53 51 42
f 2 0 8 -2 0.8 0.37 0.4 0.7 0.4 0.8 0.45 0.5
f 3 0 8 -2 2 2 2 1 1 2 1 1

i 1 0 40  ; instrument to play note sequence
i 3 0 40  ; instrument to play note sequence
</CsScore>
</CsoundSynthesizer>
