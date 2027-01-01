"""soft-python.py: Python is the host, and Csound is the instrument.
     pip install ctcsound       (and Csound itself has to be installed)
   Python decides, Csound sounds. Here, Python walks through a list of temperatures
   and turns them into pitches. Write your own numbers into the list."""
import ctcsound

ORC = """
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

instr 1
kamt   chnget "amount"
asig   = 2*phasor:a(p4)-1
aout   tone asig, 200+6000*kamt
       outall aout*.3*linseg:a(0, .01, 1, p3-.06, .3, .05, 0)
endin
"""
temperatures = [3, 4, 4, 6, 9, 13, 17, 21, 22, 19, 12, 7]      # <- a year, in degrees

cs = ctcsound.Csound()
cs.setOption("-odac")                          # write "-oyear.wav" to get a file
cs.compileOrc(ORC)
cs.start()
for i, t in enumerate(temperatures):
    cs.readScore(f"i 1 {i*.25} .4 {220 * 2**(t/12)}")
k = 0
while cs.scoreTime() < 4 and cs.performKsmps() == 0:   # Csound calculates 32 samples ...
    cs.setControlChannel("amount", min(1, k/4000))   # ... and Python turns a knob in between
    k += 1
