import DkLaw.Basic
import DkLaw.D.A20130137429

namespace DkLaw.C.B20170113505
open DkLaw

def extRefs_A20130137429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20130137429", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20130137429", "7", 0⟩]
def expectedExtFaults_A20130137429_0 : List ParaFault := []
theorem ext_verified_A20130137429_0 : checkExtParaRefsTo DkLaw.D.A20130137429.law extRefs_A20130137429_0 = expectedExtFaults_A20130137429_0 := by decide +kernel

end DkLaw.C.B20170113505
