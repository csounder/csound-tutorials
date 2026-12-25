<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lst-cube-of-waves.csd: Cube of 27 Waves
; Jeanette C. From The Csound Catalog: Last Finds. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    m_cubicon, a, kkkkkiiii
kpitch, kmx0, kmy0, kmz0, kmorph, isnaptab, ipostab, iconftab, iquality xin
kmx       =         kmx0
kmy       =         kmy0
kmz       =         kmz0

aout      init      0
          if kmorph == 0 then                   ; step the control signals using only whole numbers
kmx       =         int(kmx)
kmy       =         int(kmy)
kmz       =         int(kmz)
          endif

; Wrap the signals to fit the range 0 to 3
kmx       wrap      kmx, 0, 3
kmy       wrap      kmy, 0, 3
kmz       wrap      kmz, 0, 3

; Finally divide the signals to fit hvs' 0-1 range
kmx       =         kmx / 3
kmy       =         kmy / 3
kmz       =         kmz / 3

; Initialise some HVS variables and necessary ftables
inumparams init      128                        ; Number of harmonics (elements/params for HVS)
inumpointsx init      4                         ; Number of points along the x-axis
inumpointsy init      4                         ; Number of points along the y-axis
inumpointsz init      4                         ; number of points along tye z-axis
iouttab   ftgentmp  0, 0, 128, -2, 0            ; Output table for harmonic amplitudes
ifreqs    ftgenonce 0, 0, 128, -7, 1, 128, 129  ; Table holding harmonic freqs
isine     ftgenonce 0, 0, 32768, 10, 1          ; A sine wave for additive synthesis

; Morph the parameters/spectra in the cube
          hvs3      kmx, kmy, kmz, inumparams, inumpointsx, inumpointsy, inumpointsz, iouttab, ipostab, isnaptab, iconftab

          if iquality == 0 then                 ; use adsynt for synthesis
aout      adsynt    0.5, kpitch, isine, ifreqs, iouttab, 128
          else                                  ; use adsynt2 for synthesis
aout      adsynt    0.5, kpitch, isine, ifreqs, iouttab, 128
          endif
          xout      aout
          endop

          instr     2
kstep     line      1, p3, 4
kstep     =         int(kstep)
kpitch    =         kstep * p4
kmx       line      0, p3, 9
kmy       line      0, p3, 9
kmz       line      0, p3, 9
kmorph    init      0
aout      m_cubicon kpitch, kmx, kmy, kmz, kmorph, 1, 3, 0, 0
a0        init      0
          outs      aout*2.3, a0*2.3
          endin

          instr     1
kstep     line      1, p3, 4
kstep     =         int(kstep)
kpitch    =         kstep * p4
kmx       line      27, p3, 0
kmy       line      0, p3, 9
kmz       line      2, p3, 0
kmorph    init      1
aout      m_cubicon kpitch, kmx, kmy, kmz, kmorph, 1, 3, 0, 0
a0        init      0
          outs      a0*2.3, aout*2.3
          endin
</CsInstruments>
<CsScore>
f 1 0 3456 -23 "angel_cube1.ftable"
f 3 0 64 -23 "cube_pos.ftable"

f 100 0 128 -2 -1
f 101 0 256 16 0 256 0 1
f 102 0 256 16 0 256 1 1
f 103 0 256 16 0 256 1.125 1
f 104 0 256 16 0 256 1.25 1
f 105 0 256 16 0 256 1.375 1
f 106 0 256 16 0 256 1.5 1
f 107 0 256 16 0 256 1.625 1
f 108 0 256 16 0 256 1.75 1
f 109 0 256 16 0 256 1.875 1
f 110 0 256 16 0 256 2 1
f 111 0 256 16 0 256 2.125 1
f 112 0 256 16 0 256 2.25 1
f 113 0 256 16 0 256 2.375 1
f 114 0 256 16 0 256 2.5 1
f 115 0 256 16 0 256 2.625 1
f 116 0 256 16 0 256 2.75 1
f 117 0 256 16 0 256 2.875 1
f 118 0 256 16 0 256 3 1
f 119 0 256 16 0 256 3.125 1
f 120 0 256 16 0 256 3.25 1
f 121 0 256 16 0 256 3.375 1
f 122 0 256 16 0 256 3.5 1
f 123 0 256 16 0 256 3.625 1
f 124 0 256 16 0 256 3.75 1
f 125 0 256 16 0 256 3.875 1
f 126 0 256 16 0 256 4 1
f 127 0 256 16 0 256 4.125 1
f 128 0 256 16 0 256 4.25 1
f 129 0 256 16 0 256 4.375 1
f 130 0 256 16 0 256 4.5 1
f 131 0 256 16 0 256 4.625 1
f 132 0 256 16 0 256 4.75 1
f 133 0 256 16 0 256 4.875 1
f 134 0 256 16 0 256 5 1
f 135 0 256 16 0 256 5.125 1
f 136 0 256 16 0 256 5.25 1
f 137 0 256 16 0 256 5.375 1
f 138 0 256 16 0 256 5.5 1
f 139 0 256 16 0 256 5.625 1
f 140 0 256 16 0 256 5.75 1
f 141 0 256 16 0 256 5.875 1
f 142 0 256 16 0 256 6 1
f 143 0 256 16 0 256 6.125 1
f 144 0 256 16 0 256 6.25 1
f 145 0 256 16 0 256 6.375 1
f 146 0 256 16 0 256 6.5 1
f 147 0 256 16 0 256 6.625 1
f 148 0 256 16 0 256 6.75 1
f 149 0 256 16 0 256 6.875 1
f 150 0 256 16 0 256 7 1
f 151 0 256 16 0 256 7.125 1
f 152 0 256 16 0 256 7.25 1
f 153 0 256 16 0 256 7.375 1
f 154 0 256 16 0 256 7.5 1
f 155 0 256 16 0 256 7.625 1
f 156 0 256 16 0 256 7.75 1
f 157 0 256 16 0 256 7.875 1
f 158 0 256 16 0 256 8 1
f 159 0 256 16 0 256 8.125 1
f 160 0 256 16 0 256 8.25 1
f 161 0 256 16 0 256 8.375 1
f 162 0 256 16 0 256 8.5 1
f 163 0 256 16 0 256 8.625 1
f 164 0 256 16 0 256 8.75 1
f 165 0 256 16 0 256 8.875 1
f 166 0 256 16 0 256 9 1
f 167 0 256 16 0 256 9.125 1
f 168 0 256 16 0 256 9.25 1
f 169 0 256 16 0 256 9.375 1
f 170 0 256 16 0 256 9.5 1
f 171 0 256 16 0 256 9.625 1
f 172 0 256 16 0 256 9.75 1
f 173 0 256 16 0 256 9.875 1
f 174 0 256 16 0 256 10 1
f 175 0 256 16 0 256 10.125 1
f 176 0 256 16 0 256 10.25 1
f 177 0 256 16 0 256 10.375 1
f 178 0 256 16 0 256 10.5 1
f 179 0 256 16 0 256 10.625 1
f 180 0 256 16 0 256 10.75 1
f 181 0 256 16 0 256 10.875 1
f 182 0 256 16 0 256 11 1
f 183 0 256 16 0 256 11.125 1
f 184 0 256 16 0 256 11.25 1
f 185 0 256 16 0 256 11.375 1
f 186 0 256 16 0 256 11.5 1
f 187 0 256 16 0 256 11.625 1
f 188 0 256 16 0 256 11.75 1
f 189 0 256 16 0 256 11.875 1
f 190 0 256 16 0 256 12 1
f 191 0 256 16 0 256 12.125 1
f 192 0 256 16 0 256 12.25 1
f 193 0 256 16 0 256 12.375 1
f 194 0 256 16 0 256 12.5 1
f 195 0 256 16 0 256 12.625 1
f 196 0 256 16 0 256 12.75 1
f 197 0 256 16 0 256 12.875 1
f 198 0 256 16 0 256 13 1
f 199 0 256 16 0 256 13.125 1
f 200 0 256 16 0 256 13.25 1
f 201 0 256 16 0 256 13.375 1
f 202 0 256 16 0 256 13.5 1
f 203 0 256 16 0 256 13.625 1
f 204 0 256 16 0 256 13.75 1
f 205 0 256 16 0 256 13.875 1
f 206 0 256 16 0 256 14 1
f 207 0 256 16 0 256 14.125 1
f 208 0 256 16 0 256 14.25 1
f 209 0 256 16 0 256 14.375 1
f 210 0 256 16 0 256 14.5 1
f 211 0 256 16 0 256 14.625 1
f 212 0 256 16 0 256 14.75 1
f 213 0 256 16 0 256 14.875 1
f 214 0 256 16 0 256 15 1
f 215 0 256 16 0 256 15.125 1
f 216 0 256 16 0 256 15.25 1
f 217 0 256 16 0 256 15.375 1
f 218 0 256 16 0 256 15.5 1
f 219 0 256 16 0 256 15.625 1
f 220 0 256 16 0 256 15.75 1
f 221 0 256 16 0 256 15.875 1
f 222 0 256 16 0 256 16 1
f 223 0 256 16 0 256 16.125 1
f 224 0 256 16 0 256 16.25 1
f 225 0 256 16 0 256 16.375 1
f 226 0 256 16 0 256 16.5 1
f 227 0 256 16 0 256 16.625 1
f 228 0 256 16 0 256 16.75 1

i 1 0  9 55
i 2 0  9 55.1
i 1 9  . 110
i 2 9  . 110.2
i 1 18 . 220
i 2 18 . 220.4
i 1 27 . 330
i 2 27 . 330.6
e
</CsScore>
</CsoundSynthesizer>
