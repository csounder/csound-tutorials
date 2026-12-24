<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-modal-bank.csd: Twenty Objects to Strike
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; VALUE_DISPLAY_BOXES    WIDTH | HEIGHT | X | Y

; SLIDERS      MIN  | MAX | EXP | TYPE | DISP | WIDTH | HEIGHT | X | Y
gkq       init      500  ; Q, 1 to 5000
gkrel     init      0.1  ; Release Time, 0.01 to 20

; COUNTERS     MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gktype    init      0    ; Type:, 0 to 20
; TEXT BOXES       TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

          opcode    dahina, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.89
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*4.95
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*6.99
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*8.01
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*9.02
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/6
          clear     amix
          endop

          opcode    banyan, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.0
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*3.01
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*4.01
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*4.69
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*5.63
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/6
          clear     amix
          endop

          opcode    xylophone, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*3.932
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*9.538
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*16.688
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*24.566
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*31.147
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/6
          clear     amix
          endop

          opcode    tibetan_bowl_180, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.77828
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*5.18099
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*8.16289
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*11.66063
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*15.63801
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*19.99
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/7
          clear     amix
          endop

          opcode    spinel_sphere, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.026513174725
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.4224916858532
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.4478690202098
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.4661959580455
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.499452545408
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.7891839345101
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.8768994627782
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.9645945254541
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.9786543873113
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.0334612432847
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.1452852391916
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.1561524686621
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.2533435661294
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.2905090816065
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.3331798413917
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.4567715528268
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.4925556408289
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.5661806088514
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.6055768738808
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.6692760296751
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.7140956766436
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.7543617293425
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.7710411870043
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/24
          clear     amix
          endop

          opcode    pot_lid, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*3.2
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*6.23
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*6.27
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*9.92
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*14.15
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/6
          clear     amix
          endop

          opcode    red_cedar_wood_plate, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.47
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.09
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.56
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/4
          clear     amix
          endop

          opcode    tubular_bell, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*272/437
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*538/437
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*874/437
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1281/437
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1755/437
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2264/437
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2813/437
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*3389/437
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*4822/437
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*5255/437
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/10
          clear     amix
          endop

          opcode    redwood_wood_plate, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.47
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.11
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.57
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/4
          clear     amix
          endop

          opcode    douglas_fir_wood_plate, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.42
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.11
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.47
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/4
          clear     amix
          endop

          opcode    uniform_wooden_bar, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.572
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*4.644
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*6.984
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*9.723
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*12
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/6
          clear     amix
          endop

          opcode    uniform_aluminium_bar, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.756
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*5.423
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*8.988
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*13.448
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*18.680
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/6
          clear     amix
          endop

          opcode    vibraphone_1, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*3.984
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*10.668
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*17.979
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*23.679
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*33.642
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/6
          clear     amix
          endop

          opcode    vibraphone_2, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*3.997
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*9.469
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*15.566
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*20.863
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*29.440
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/6
          clear     amix
          endop

          opcode    chalandi_plates, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.72581
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*5.80645
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*7.41935
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*13.91935
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/5
          clear     amix
          endop

          opcode    tibetan_bowl_152, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.66242
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*4.83757
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*7.51592
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*10.64012
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*14.21019
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*18.14027
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/7
          clear     amix
          endop

          opcode    tibetan_bowl_140, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.76515
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*5.12121
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*7.80681
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*10.78409
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/5
          clear     amix
          endop

          opcode    wine_glass, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.32
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*4.25
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*6.63
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*9.38
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/5
          clear     amix
          endop

          opcode    small_hand_bell, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*1
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.0019054878049
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.7936737804878
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.8009908536585
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.5201981707317
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.5224085365854
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.9907012195122
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.9940548780488
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*3.7855182926829
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*3.8061737804878
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*4.5689024390244
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*4.5754573170732
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*5.0296493902439
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*5.0455030487805
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*6.0759908536585
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*5.9094512195122
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*6.4124237804878
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*6.4430640243902
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*7.0826219512195
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*7.0923780487805
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*7.3188262195122
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*7.5551829268293
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/22
          clear     amix
          endop

          opcode    albert_clock_bell, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*2.043260
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.482916
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.000000
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*3.328848
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*4.761811
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.477056
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*0.612007
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.661295
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.002793
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*4.023776
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*0.254139
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.043916
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*4.032463
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.659438
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*4.775560
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*5.500494
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*3.331014
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*0.809697
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.391301
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*0.254098
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1.901476
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*2.366563
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/22
          clear     amix
          endop

          opcode    wood_block, a, akk
ain, kbasfrq, kq xin
amix      init      0

kfrq      =         kbasfrq*915/915
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1540/915
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*1863/915
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
kfrq      =         kbasfrq*3112/915
          if sr/kfrq>=3.1415927 then
asig      mode      ain, kfrq, kq
amix      =         amix + asig
          endif
          xout      amix/4
          clear     amix
          endop

          instr     1
ifilt     =         6+p5*(13-(6))/127
icps      =         cpsmidinn(p4)
asig      mpulse    1, 0
asig      butlp     asig, cpsoct(ifilt)
itype     init      i(gktype)
          if itype==0 then
aout      dahina    asig, icps, gkq
          elseif itype==1 then
aout      banyan    asig, icps, gkq
          elseif itype==2 then
aout      xylophone asig, icps, gkq
          elseif itype==3 then
aout      tibetan_bowl_180 asig, icps, gkq
          elseif itype==4 then
aout      spinel_sphere asig, icps, gkq
          elseif itype==5 then
aout      pot_lid   asig, icps, gkq
          elseif itype==6 then
aout      red_cedar_wood_plate asig, icps, gkq
          elseif itype==7 then
aout      tubular_bell asig, icps, gkq
          elseif itype==8 then
aout      redwood_wood_plate asig, icps, gkq
          elseif itype==9 then
aout      douglas_fir_wood_plate asig, icps, gkq
          elseif itype==10 then
aout      uniform_wooden_bar asig, icps, gkq
          elseif itype==11 then
aout      uniform_aluminium_bar asig, icps, gkq
          elseif itype==12 then
aout      vibraphone_1 asig, icps, gkq
          elseif itype==13 then
aout      vibraphone_2 asig, icps, gkq
          elseif itype==14 then
aout      chalandi_plates asig, icps, gkq
          elseif itype==15 then
aout      tibetan_bowl_152 asig, icps, gkq
          elseif itype==16 then
aout      tibetan_bowl_140 asig, icps, gkq
          elseif itype==17 then
aout      wine_glass asig, icps, gkq
          elseif itype==18 then
aout      small_hand_bell asig, icps, gkq
          elseif itype==19 then
aout      albert_clock_bell asig, icps, gkq
          elseif itype==20 then
aout      wood_block asig, icps, gkq
          endif
aenv      linsegr   1, i(gkrel), 0
          outall    aout * aenv
          endin
</CsInstruments>
<CsScore>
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
