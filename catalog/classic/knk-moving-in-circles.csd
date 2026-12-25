<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-moving-in-circles.csd: Sound Moving in Circles
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; arate calculation for dbamp
; used in movest
          opcode    dbamp2, a, a
aval      xin
          xout      log(abs(aval)) / 0.11512925
          endop

; stereo pan + distance + doppler
; adist (source distance) and imicsep (microphone separation) in meters.
; aang in degrees (0 - 360)
          opcode    movest, aa, aaai
asrc, adist, aang, imicsep xin
imichalf  =         imicsep*0.5

asrcL     =         asrc
asrcR     =         asrc

adistL    =         sqrt(pow(imichalf, 2) + pow(adist, 2) - 2*imichalf*adist * cos((aang+90) * (3.1415927/180)))
adistR    =         sqrt(pow(imichalf, 2) + pow(adist, 2) - 2*imichalf*adist * cos((180 - (aang+90)) * (3.1415927/180)))
adistL    =         limit(adistL, 0.18, 100)
adistR    =         limit(adistR, 0.18, 100)
adelL     =         0.008 * adistL
adelR     =         0.008 * adistR

adelwing1 vdelayx   asrcL, abs(adelL), 0.8, 64
adelwing2 vdelayx   asrcR, abs(adelR), 0.8, 64

aflysigL  tone      adelwing1, (19000/(adistL*adistL*adistL)+1000), 1
aflysigR  tone      adelwing2, (19000/(adistR*adistR*adistR)+1000), 1

adistampL =         ampdbfs(dbamp2(sqrt(1/(adistL^2))))
adistampR =         ampdbfs(dbamp2(sqrt(1/(adistR^2))))

aleft     =         aflysigL*adistampL
aright    =         aflysigR*adistampR
          xout      aleft, aright
          endop

; convenience wrappers
          opcode    movest, aa, aiii
asrc, idist, iang, imicsep xin
adist     =         a(idist)
aang      =         a(iang)
aleft, aright movest    asrc, adist, aang, imicsep
          xout      aleft, aright
          endop

          opcode    movest, aa, aiai
asrc, idist, aang, imicsep xin
adist     =         a(idist)
aleft, aright movest    asrc, adist, aang, imicsep
          xout      aleft, aright
          endop

          opcode    movest, aa, aaii
asrc, adist, iang, imicsep xin
aang      =         a(iang)
aleft, aright movest    asrc, adist, aang, imicsep
          xout      aleft, aright
          endop

          instr     1
kturn     init      0.15  ; Turns per second, -1 to 1
kfar      init      2     ; Distance, 0 to 2.2
ain       diskin2   "drumloop.aif", 1, 0, 1
aang      phasor    kturn
adist     =         2.5 + oscili:a(kfar, kturn*1.7)
aL, aR    movest    ain*.6, adist, aang*360, .3
          outs      aL*.87, aR*.87
          endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
