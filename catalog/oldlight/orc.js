/* Old Light: the instruments. Dr.B & Dr.C, January 2027 */
export const ORC=`instr 1                              ; one dark line of a star, as a tone. p4 Hertz, p5 loud, p6 left to right, p7 how long it comes, p8 voice, p9 dark (0 to 1)
ie     = min(p7, p3*.45)
aenv   linseg 0, ie, 1, max(.01, p3-ie*2), 1, ie, 0
kv     = 1+.0015*jspline:k(1, .3, 1.5)
if p8 == 0 then                      ; glass
 asig  = poscil:a(.6, p4*kv)+poscil:a(.16, p4*2.003)+poscil:a(.05*(1-p9), p4*4.01)
elseif p8 == 1 then                  ; bowed
 asig  = vco2(.45, p4*kv)+vco2(.45, p4*1.0021)
 asig  tone asig, p4*(1.2+4*(1-p9))
 asig  tone asig, p4*(1.2+4*(1-p9))
else                                 ; a bell: struck, and then it only remembers
 asig  = poscil:a(1, p4)+poscil:a(.5, p4*2.756)*expon:a(1, p3, .05)+poscil:a(.25*(1-p9), p4*5.404)*expon:a(1, p3, .01)
 asig  = asig*.7*expon:a(1, p3, .004)
 aenv  linseg 0, .003, 1, p3-.053, 1, .05, 0
endif
asig   = asig*aenv*p5
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 2                              ; the light itself: noise, as wide as the rainbow. p4 violet end, p5 red end in Hertz, p6 loud, p7 how much more violet than red, p8 comes in, then five dark lines
aenv   linseg 0, p8, 1, max(.01, p3-p8*2), 1, p8, 0
iw     = p4-p5
anoi   rand .5, 2
a1     butterbp anoi, p5+iw*.17, iw*.34 ; red
a2     butterbp anoi, p5+iw*.5, iw*.34  ; green
a3     butterbp anoi, p5+iw*.83, iw*.34 ; violet
asig   = a1*(1-p7)+a2*.6+a3*p7
ii     = 9
while ii <= 13 do                    ; take the strongest lines out again. This is how a star is really written
 ic    = p(ii)
 ii   += 1
od
asig   butterbr asig, max(40, p9), 9
asig   butterbr asig, max(40, p10), 9
asig   butterbr asig, max(40, p11), 9
asig   butterbr asig, max(40, p12), 9
asig   butterbr asig, max(40, p13), 9
asig   = asig*aenv*p6
aL     delay asig, .0071
gaL    = gaL+asig
gaR    = gaR+aL
endin

instr 3                              ; a star that breathes. p4 Hertz, p5 loud, p6 left to right, p7 its curve, p8 its period in seconds, p9 where in the period it begins, p10 voice
kph    phasor 1/p8, p9
kl     tablei kph, p7, 1
kl     port kl, .04, -1
aenv   linseg 0, 1.5, 1, max(.01, p3-4), 1, 2.5, 0
if p10 == 0 then
 asig  = poscil:a(.6, p4)+poscil:a(.3*kl*kl, p4*2.002)+poscil:a(.12*kl*kl*kl, p4*3.01)
else
 asig  = vco2(.5, p4)+vco2(.4, p4*1.0026)
 asig  tone asig, p4*(.7+5*kl*kl)
endif
asig   = asig*a(kl*kl)*aenv*p5
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin`.replace(/ii     = 9\nwhile[\s\S]*?od\n/,'');
export const ROOM=`instr 90
aL, aR reverbsc gaL*.5*gkRoom+gaR*.1*gkRoom, gaR*.5*gkRoom+gaL*.1*gkRoom, .93, 6500
aL     = (gaL+aL)*gkVol
aR     = (gaR+aR)*gkVol
       outs tanh(aL), tanh(aR)
gaL    = 0
gaR    = 0
endin`;
