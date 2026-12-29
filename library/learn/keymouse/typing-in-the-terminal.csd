; Play with the letters of your computer keyboard, in a terminal: csound typing-in-the-terminal.csd
; From the lesson "The computer keyboard and the mouse as an instrument", Dr.B's Csound Instrument Library. Dr.B & Dr.C
<CsoundSynthesizer>
<CsOptions>
-odac -d -m0
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

; which key of the piano belongs to which character? -1: none
giKey  ftgen 0, 0, 128, -2, -1
gkOct  init 0
gaL    init 0
gaR    init 0

instr 1                              ; fills the table: A W S E D F T G Y H U J K O L P
Srow   = "awsedftgyhujkolp"
indx   = 0
while indx < 128 do
         tableiw -1, indx, giKey
  indx  += 1
od
indx   = 0
while indx < 16 do
         tableiw 60+indx, strchar:i(Srow, indx), giKey
         tableiw 60+indx, strchar:i(Srow, indx)-32, giKey ; the capital letters, too
  indx  += 1
od
endin

instr 2                              ; the watcher
kcode, kdown sensekey
if kcode > 0 && kcode < 128 && kdown == 1 then
  if kcode == 49 then                ; 1: one octave down
    gkOct = max(gkOct-1, -3)
  elseif kcode == 50 then            ; 2: one octave up
    gkOct = min(gkOct+1, 3)
  else
    kkey table kcode, giKey
    if kkey > 0 then                 ; capital letters are louder
      schedulek 3, 0, .8, kkey+12*gkOct, (kcode < 97 ? .9 : .55)
    endif
  endif
endif
endin

instr 3
icps   = cpsmidinn(p4)
asig   = vco2(.4, icps)+vco2(.3, icps*1.004, 2, .3)
asig   zdf_ladder asig, min(300+icps*8*p5*expon:k(1, .5, .1), 14000), 3
asig   = asig*linseg:a(0, .004, 1, p3-.304, .4, .3, 0)*p5*.6
gaL    = gaL+asig
gaR    = gaR+asig*.8
endin

instr 90
aL, aR reverbsc gaL, gaR, .82, 7000
       outs tanh(gaL+aL*.25), tanh(gaR+aR*.25)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1  0 .1
i 2  0 36000
i 90 0 36000
</CsScore>
</CsoundSynthesizer>
