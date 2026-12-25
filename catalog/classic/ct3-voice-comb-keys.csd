<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-voice-comb-keys.csd: Tune a Voice with a Keyboard
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
inote     =         p4
ipch      =         inote/60
icps      =         cpsmidinn(p4)
ip3       =         6.45669             ; controller 16, 1 to 8
kp4       init      1007.87             ; controller 7, 0 to 2000
ip5       =         icps
ip6       =         0.192126            ; controller 14, .1 to .4
kp7       init      0.761417            ; controller 13, .1 to .8
kp8       init      0.411811            ; controller 12, .1 to .5
kpch      init      0.015748            ; controller 1, -2 to 2
a1        diskin2   "fox.wav", 1, 0, 1  ; the live input
a1        =         a1*32768
; a2 diskin "hellorcb.aif", kpch+ipch, 0, 1
; a1  =  a1+(a2*.8)
; ar repluck iplk, xam, icps, kpick, krefl, axcite
asig      repluck   ip6, kp4, ip5*.5, kp7, kp8, a1
kmgate    linsegr   0, .01, 1, 1, 0
          outall    (asig * kmgate)/32768
          endin
</CsInstruments>
<CsScore>
; basic alpass score file
; sine wave
f 1 0.0 4096 10 1
; linear rise
f 2 0.0 2049 7 0 2049 1
; linear fall
f 3 0.0 2049 7 1 2049 0
; exponential rise
f 4 0.0 2049 5 .001 2049 1
; exponential rise
f 5 0.0 2049 5 1 2049 .001
f 6 0 513 5 .001 512 1 1 1
f 7 0 513 7 0 512 1 1 1
f 8 0 513 7 1 512 0 1 0

f 9 0 1024 -8 .1 512 .9 512 .1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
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
