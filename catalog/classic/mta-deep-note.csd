<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-deep-note.csd: Deep Note, a Reconstruction
; Quetzel Herzig. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; 0dbfs = 1.0

; RECREATING ANDY MOORER'S THX "DEEP NOTE" FROM 1982
; PATCH BY QUETZEL HERZIG

          instr     1                                           ; 12 HARMONIC SAWTOOTH VOICE

kdest[]   fillarray 75, 75, 150, 150, 300, 600, 1200, 2400, 4800 ; array of destination frequencies, doubled bass frequencies to increase chance of bass voices || call w/ "kdest[1]", etc.

          seed      0                                           ; ensures that "bexprnd" opcodes generate new values each initialization

kcount    active    1
idest     betarand  8, 1, 1                                     ; random floating point [-2.5,2.5]
idest2    =         int(idest)                                  ; converts "idest" to integer 0-5 to feed array call

irand     betarand  1, 1, 1                                     ; discrete random number to feed to frequency lfo phase
iamp      =         ampdb (p4)
ipan      bexprnd   .5                                          ; initializes random pan postion (-0.5,0.5)
ifreq     bexprnd   100
ifreq2    =         300+ifreq                                   ; offsets static (-100,100) range to a center value of 300 making the range (200,400)
ipfreq    =         100+ifreq                                   ; moves freq value (-100,100) into the postive value range (0,200)
ksweep    transeg   0, 8, 0, 0.1, 6, .99, 1
kflfo     oscil3    .01*(ipfreq/200), 0.1, 2, irand             ; pitch drift w/scaling for fundemental & random phase init
kfreq     =         ((1-ksweep)*ifreq2)+(ksweep*kdest[idest2])  ; utilizes ksweep envelope to move between initial random frequencies and the destination frequencies from the array
krtl      =         sqrt(2)/2*cos(ipan)+sin(ipan)               ; constant power panning
krtr      =         sqrt(2)/2*cos(ipan)-sin(ipan)

aosc      oscil     iamp/kcount*(1/kfreq*3+1), kfreq+(kfreq*kflfo), 1 ; THE CORE SOUND || divides dB value by # of the active voices (updated at k-rate) then weights bass frequencies a little louder (needs some tweaking)
afilt     butterlp  aosc, kfreq*5                               ; 2-pole LPF to tame higher harmonics
aout      linen     afilt, 15, 25, 1                            ; master volume envelope for fade-in and fade-out
aball     =         aout*krtl
abalr     =         aout*krtr
          outs      (aball/32768)*.51, (abalr/32768)*.51

          endin
</CsInstruments>
<CsScore>
; FTABLE
; f#    t size    GEN    stufff
f 1 0 16384 10 1 .5 .333 .25 .2 .167 .1428 .125 .111 .1 .0909 .0833 .0769  ; hi-res sawtooth with 12 harmonics (Moorer mentioned that he used a synthesised cello with 12 audible harmonics in the original sound)
f 2 0 16384 10 1  ; hecka hi-res SINE

i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
e
</CsScore>
</CsoundSynthesizer>
