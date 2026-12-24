<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-cook-fold.csd: Limit, Mirror, Wrap
; Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1       ; Limit / Mirror / Wrap

igain1    =         p4      ; Gain start
igain2    =         p5      ; Gain end
ilevl1    =         p6*.85  ; +Level
ilevl2    =         p7*.85  ; -Level
imode     =         p8      ; 1=Limit, 2=Mirror, 3=Wrap

kgain     line      igain1, p3, igain2

ain       diskin2   "sa_BT_Fast_Satellite.wav", 1, 0, 1
ain       =         ain*kgain

          if imode = 1 goto limit
          if imode = 2 goto mirror
a1        wrap      ain, ilevl2, ilevl1
          goto out

limit:
a1        limit     ain, ilevl2, ilevl1
          goto out

mirror:
a1        mirror    ain, ilevl2, ilevl1

out:
          outall    a1

          endin
</CsInstruments>
<CsScore>
; Mode: 1=Limit 2=Mirror 3=Wrap
; Gain1=Start
; Gain2=End

;   Strt Leng Gain1 Gain2 +Levl -Levl Mode
i 1 0.00 3    4.00  1.00  0.25  -1.00 1
s
;   Strt Leng Gain1 Gain2 +Levl -Levl Mode
i 1 1.00 3    4.00  1.00  0.25  -1.00 2
s
;   Strt Leng Gain1 Gain2 +Levl -Levl Mode
i 1 1.00 3    4.00  1.00  0.25  -1.00 3
e
</CsScore>
</CsoundSynthesizer>
