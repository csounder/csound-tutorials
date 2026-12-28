<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1
seed 0

; "localhost" is this computer. For another one, write its number, such as "192.168.1.20".

instr 1
kcount init 0
kfrq   init 220
kamp   init .3
if metro:k(4) == 1 then
  kfrq = 220*semitone(int(random:k(0, 5.999))*3)
  kamp random .1, .4
  kcount = kcount+1                  ; a letter goes out whenever this number changes
endif
       OSCsend kcount, "localhost", 7770, "/synth/note", "ff", kfrq, kamp
kcut   = .5+.45*sin(6.283*.1*timeinsts())
kslow  = int(timeinsts()*20)         ; twenty letters in a second are enough
       OSCsend kslow, "localhost", 7770, "/synth/filter", "f", kcut
endin
</CsInstruments>
<CsScore>
i 1 0 60
</CsScore>
</CsoundSynthesizer>
