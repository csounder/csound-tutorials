<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-follow-me.csd: Follow My Pitch
; Jason Adams. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; +   +
; + jason adams.... nice guy... does music +
; ++++++++++++++++++++++++++++++++++++++++++++++    ACOUSTIC PITCH TRACKER WITH MIDI CONTROL

garvb     init      0

          instr     1

a1        diskin2   "fox.wav", 1, 0, 1                          ; the live input

kp, ka    ptrack    a1, 2048                                    ; pitch track of bass, hop size controls accuracy of freq & rhythm response
kcps      port      kp, .01
kamp      port      ka, .01
ilfodel   =         .2
ilfodepth =         .005
ilfofunc  =         1                                           ; random lfo action on the mod index
ilfofreq  =         2.000

          timout    0, ilfodel, output
klfoctl   linenr    1, .05, .5, .01
krndz     randi     .01, 15
klfo      oscil     klfoctl*ilfodepth+krndz, ilfofreq*klfoctl, ilfofunc
output:

kdb       =         ampdb(kamp)

kc1       init      1.01575                                     ; controller 20, 1 to 3
kc2       init      22.6693                                     ; controller 21, 2 to 127
kndx      init      47.1102                                     ; controller 22, 1 to 123
ifn1      =         1

irvb      =         p4                                          ; reverb
          if (kdb > .05) kgoto printit                          ; makeshift logic gate.... help from Mike Moser-Booth
kdb       =         0

printit:
aout      foscili   kdb*0dbfs, kcps, kc1, kc2, kndx*klfo, ifn1  ; synth responding to Amplitude and Frequency of bass

          outs      aout*.87, aout*.87

garvb     =         garvb+(aout*irvb)
          endin

          instr     199                                         ; global reverb
idur      =         p3
irvbtim   =         p4
ihiatn    =         p5

arvb      nreverb   garvb, irvbtim, ihiatn
          outs      arvb*.87, arvb*.87
garvb     =         0

          endin
</CsInstruments>
<CsScore>
f 1 0 32768 10 1

i 199 0 36 3 .1  ; global reverb on

i 1 0 36 .1  ; instrument on
e
</CsScore>
</CsoundSynthesizer>
