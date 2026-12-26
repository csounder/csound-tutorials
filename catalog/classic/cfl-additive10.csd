<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-additive10.csd: Additive 10
; Iain McCurdy, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  Additive 10
; ;  based on the QuteCsound Example:
; ;  "Harmonic Additive Synthesis 1"
; ;  by Iain McCurdy
; ; Expanded for CsoundForLive by Colman O'Reilly
; ; www.csoundforlive.com
gkatt     init      0.01      ; Envelope: Attack, 0.001 to 6
gkdec     init      1         ; Envelope: Decay, 0 to 1
gksus     init      1         ; Envelope: Sustain, 0 to 1
gkrel     init      0.5       ; Envelope: Release, 0.001 to 6
gklfotype init      1         ; LFO: Shape, 0 to 5
gkspread  init      0.5       ; Spread, 0 to 1
gkdetune  init      0         ; Detune, -0.5 to 0.5
gklfoamp  init      0         ; LFO: Amplitude, 0 to 50
gklforate init      4.7       ; LFO: Rate, 0 to 20
gkq       init      0         ; Resonance, 0 to 1
gkPartAmp1 init      1        ; Partials: 1, 0 to 1
gkPartAmp2 init      0.5      ; Partials: 2, 0 to 1
gkPartAmp3 init      0.33333  ; Partials: 3, 0 to 1
gkPartAmp4 init      0.25     ; Partials: 4, 0 to 1
gkPartAmp5 init      0.2      ; Partials: 5, 0 to 1
gkPartAmp6 init      0.166667 ; Partials: 6, 0 to 1
gkPartAmp7 init      0.14     ; Partials: 7, 0 to 1
gkPartAmp8 init      0.125    ; Partials: 8, 0 to 1
gkPartAmp9 init      0.11     ; Partials: 9, 0 to 1
gkPartAmp10 init      0       ; Partials: 10, 0 to 1
gkwarp    init      1         ; Warp partial spacing, 0 to 2
gkcenttmp init      0         ; Cents, -100 to 100
gksemi    init      0         ; Semitones, -12 to 12
gkcut     init      0         ; Kcut
gkharm    init      0         ; Kharm
gkvoices  init      12        ; Number of voices, 1 to 16
gkdelfo   init      0.5       ; LFO: Onset delay, 0 to 30
gkfco     init      20000     ; Filter: Cutoff frequency, 20 to 20000
gkfiltatt init      1         ; Filter: Attack, 0.001 to 6
gkfiltdec init      1         ; Filter: Decay, 0 to 1
gkfiltsus init      1         ; Filter: Sustain, 0 to 1
gkfiltrel init      0.5       ; Filter: Release, 0.001 to 6
gkfiltadsrbypass init      0  ; Filter: ADSR bypass, 0 to 1

; Original GUI defaults; native host reapplies current values before prime.

          seed      0

gisine    ftgen     0, 0, 4096, 10, 1 ; Sine Wave
          turnon    22
          instr     1999      ; the end
          event_i   "e", 0, 10
          endin

          instr     2
irnd1     gauss     1
irnd2     gauss     1
irnd3     gauss     1
irnd4     gauss     1
irnd5     gauss     1
irnd6     gauss     1
irnd7     gauss     1
irnd8     gauss     1
irnd9     gauss     1
irnd10    gauss     1

krnd      init      0         ; Partial spacing random factor, 0 to 1

gkrnd1    =         1+(irnd1*krnd)
gkrnd2    =         1+(irnd2*krnd)
gkrnd3    =         1+(irnd3*krnd)
gkrnd4    =         1+(irnd4*krnd)
gkrnd5    =         1+(irnd5*krnd)
gkrnd6    =         1+(irnd6*krnd)
gkrnd7    =         1+(irnd7*krnd)
gkrnd8    =         1+(irnd8*krnd)
gkrnd9    =         1+(irnd9*krnd)
gkrnd10   =         1+(irnd10*krnd)
          endin

          instr     1
kcut      tonek     gkcut, 10
kharm     tonek     gkharm, 10
kspread   tonek     gkspread, 10
kdetune   tonek     gkdetune, 10
kq        tonek     gkq, 10

; ;Tuning Block:
gkbend    init      0         ; pitch bend
kcenttmp  =         gkcenttmp
ksemi     =         gksemi
imidinn   =         p4
kcent     =         kcenttmp * 0.01
kfrq1     =         cpsmidinn(imidinn + ksemi + kcent + gkbend)
kfrq2     =         cpsmidinn(imidinn + ksemi + kcent + kdetune + gkbend)
iamp      =         1*p5/127

igainscale =         .5

kPartAmp1 =         gkPartAmp1
kPartAmp2 =         gkPartAmp2
kPartAmp3 =         gkPartAmp3
kPartAmp4 =         gkPartAmp4
kPartAmp5 =         gkPartAmp5
kPartAmp6 =         gkPartAmp6
kPartAmp7 =         gkPartAmp7
kPartAmp8 =         gkPartAmp8
kPartAmp9 =         gkPartAmp9
kPartAmp10 =         gkPartAmp10
kwarp     =         gkwarp    ; 0-2

klfoamp   tonek     gklfoamp, 10
klforate  tonek     gklforate, 10
kdelfo    madsr     i(gkdelfo), .001, 1, 1 ; lfo onset delay

kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
klfo      lfo       klfoamp*kdelfo, klforate, i(gklfotype)

apart1    oscili    iamp*kPartAmp1*kenv, (kfrq1 * gkrnd1)+klfo, gisine
apart2    oscili    iamp*kPartAmp2*kenv, ((kfrq1+(kfrq1*kwarp))   * gkrnd2)+klfo, gisine
apart3    oscili    iamp*kPartAmp3*kenv, ((kfrq1+(kfrq1*2*kwarp)) * gkrnd3)+klfo, gisine
apart4    oscili    iamp*kPartAmp4*kenv, ((kfrq1+(kfrq1*3*kwarp)) * gkrnd4)+klfo, gisine
apart5    oscili    iamp*kPartAmp5*kenv, ((kfrq1+(kfrq1*4*kwarp)) * gkrnd5)+klfo, gisine
apart6    oscili    iamp*kPartAmp6*kenv, ((kfrq2+(kfrq2*5*kwarp)) * gkrnd6)+klfo, gisine
apart7    oscili    iamp*kPartAmp7*kenv, ((kfrq2+(kfrq2*6*kwarp)) * gkrnd7)+klfo, gisine
apart8    oscili    iamp*kPartAmp8*kenv, ((kfrq2+(kfrq2*7*kwarp)) * gkrnd8)+klfo, gisine
apart9    oscili    iamp*kPartAmp9*kenv, ((kfrq2+(kfrq2*8*kwarp)) * gkrnd9)+klfo, gisine
apart10   oscili    iamp*kPartAmp10*kenv, ((kfrq2+(kfrq2*9*kwarp)) * gkrnd10)+klfo, gisine

aout1     =         apart1 + apart2 + apart3 + apart4 + apart5
aout2     =         apart6 + apart7 + apart8 + apart9 + apart10

          if gkfiltadsrbypass == 0 then
aoutA     moogladder aout1, gkfco, gkq*.99
aoutB     moogladder aout2, gkfco, gkq*.99
aout1     balance   aoutA, aout1
aout2     balance   aoutB, aout2
          else
kfilt     madsr     i(gkfiltatt), i(gkfiltdec), i(gkfiltsus), i(gkfiltrel)
aout1     moogladder aout1, kfilt*gkfco, gkq*.99
aout2     moogladder aout2, kfilt*gkfco, gkq*.99
aout1     clip      aout1, 0, .99
aout2     clip      aout2, 0, .99
          endif

; ;Spread Section:
aoutL     =         ((aout1 * kspread) + (aout2 * (1 - kspread))) *.5
aoutR     =         ((aout1 * (1-kspread)) + (aout2 * kspread))   *.5

          outs      (aoutL*igainscale)*2.4, (aoutR*igainscale)*2.4
          endin

; ; Voice "Stealing" Instrument
          instr     22
kinstr    init      1
kactive   active    kinstr
          if kactive > gkvoices then
          turnoff2  kinstr, 1, 0
          endif
          endin

; Init-only native Off/overflow reset; leave the randomization controller intact.
</CsInstruments>
<CsScore>
i 1999 0 10  ; stops after 10 seconds
i 2    0 7.5
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
