/* Norden's Wish: an organ, a choir, strings, and a bell for the golden point. Dr.B & Dr.C, January 2027 */
export const COL={organ:'A small organ',choir:'A choir that hums',strings:'Strings',plain:'Four soft tones'},CK=Object.keys(COL);
export const LIVE=`instr 1                              ; one tone of a voice
; p4 = loudness, p5 = key, p6 = which sound, p7 = left or right
icps   = cpsmidinn(p5)
iat    = (p6 == 1 ? .09 : p6 == 2 ? .07 : .025)
kenv   linseg 0, iat, 1, max(.02, p3-iat-.09), .92, .09, 0
kvib   = poscil:k(icps*.0045*(p6 == 1 || p6 == 2 ? 1 : 0), 5.1+p7)*linseg:k(0, .5, 1, 1, 1)
if p6 == 0 then                      ; organ: an octave, a fifth, and the octaves above
  asig = poscil:a(.5, icps)+poscil:a(.3, icps*2)+poscil:a(.1, icps*3)+poscil:a(.14, icps*4)+poscil:a(.04, icps*8)
elseif p6 == 1 then                  ; voices: a bright wave, and the mouth in front of it
  asw  = (vco2(.3, icps+kvib)+vco2(.3, icps*1.004+kvib))*.5
  asig = butterbp(asw, 420, 130)*2.2+butterbp(asw, 820, 160)*1.5+butterbp(asw, 2600, 320)*.5+butterlp(asw, icps*1.4)*.5
elseif p6 == 2 then                  ; strings
  asw  = vco2(.22, icps+kvib)+vco2(.22, icps*1.005+kvib)+vco2(.22, icps*.996)
  asig = butterlp(asw, 700+icps*3)*.9
else
  asig = poscil:a(.75, icps)+poscil:a(.12, icps*2)
endif
asig   = asig*kenv*p4*(p6 == 1 ? 3.1 : p6 == 2 ? 2.3 : p6 == 3 ? .9 : 1)
aL, aR pan2 asig, p7
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 2                              ; the bell of the golden point
; p4 = loudness, p5 = key
icps   = cpsmidinn(p5)
aenv   expon 1, p3, .001
asig   = (poscil:a(.5, icps)+poscil:a(.3, icps*2.01)*aenv+poscil:a(.2, icps*2.98)*aenv+poscil:a(.12, icps*4.21)*aenv*aenv)*aenv*p4
gaL    = gaL+asig*.6
gaR    = gaR+asig*.8
endin`;
