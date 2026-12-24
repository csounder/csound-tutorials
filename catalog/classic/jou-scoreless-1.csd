<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-scoreless-1.csd: Scoreless Csound: a Loop at the Start
; Victor Lazzarini. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ipch      init      8.01
icnt      init      0
icnt2     init      0
idur      init      0.1
          until icnt2 > 4 do
start:
          if icnt > 5 igoto end
          schedule  1, (icnt2*5 + icnt)*idur, idur, 0, ipch
ipch      =         (icnt == 1 ? ipch+0.03 : ipch+0.02)
icnt      +=        1
          igoto start
end:
icnt      =         0
icnt2     +=        1
ipch      =         8.01+ icnt2*0.01
          od
          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     1
kctrl     linseg    0, p3/2, .305, p3/2, 0
asig      oscili    kctrl, cpspch(p5)
          outall    asig
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
