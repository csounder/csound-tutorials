"""python3 vst3-few-parameters.py wrapasvst3.cpp : Live lists the parameters of a plugin by itself when there are 64 or fewer, and it counts all of them.
clap-wrapper adds 131 for each MIDI channel of a VST3 (controllers and programs). Here only three stay: sustain pedal, aftertouch and pitch bend.
A controller that belongs to a fader goes straight to the parameter of the fader (drb_cc in plugin.cpp)."""
import sys
p=sys.argv[1]; s=open(p).read()
def swap(a,b):
    global s
    if s.count(a)<1: sys.exit('The wrapper has changed: '+a)
    s=s.replace(a,b,1)
if 'drb_cc' not in s:
    swap('tresult PLUGIN_API ClapAsVst3::getMidiControllerAssignment(','extern "C" uint32_t drb_cc(const void *plugin, int cc);\ntresult PLUGIN_API ClapAsVst3::getMidiControllerAssignment(')
    swap('      id = _IMidiMappingIDs[channel][midiControllerNumber];','      id = _IMidiMappingIDs[0][midiControllerNumber];\n      if (id == Vst::kNoParamId && midiControllerNumber < 128)\n        id = drb_cc(_plugin->_plugin, midiControllerNumber);\n      if (id == Vst::kNoParamId) return kResultFalse;')
    swap('channel < _numMidiChannels;','channel < 1;')
    swap('i < Vst::ControllerNumbers::kCountCtrlNumber; ++i)\n      {','i < Vst::ControllerNumbers::kCountCtrlNumber; ++i)\n      {\n        if (i != 64 && i != Vst::ControllerNumbers::kAfterTouch && i != Vst::ControllerNumbers::kPitchBend)\n        {\n          _IMidiMappingIDs[channel][i] = Vst::kNoParamId;\n          continue;\n        }')
    swap('        p->setUnitID(midiUnitInfo.id);','        p->setUnitID(Vst::kRootUnitId);')
    swap('      // if (false)\n','      if (false)\n')
    open(p,'w').write(s)
