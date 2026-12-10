import DkLaw.Basic
import DkLaw.D.A20220080130

namespace DkLaw.C.B20220082305
open DkLaw

def extRefs_A20220080130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220080130", "33", 2⟩, ⟨"Indledning (hjemmel)", "A20220080130", "57", 2⟩]
def expectedExtFaults_A20220080130_0 : List ParaFault := []
theorem ext_verified_A20220080130_0 : checkExtParaRefsTo DkLaw.D.A20220080130.law extRefs_A20220080130_0 = expectedExtFaults_A20220080130_0 := by decide +kernel

end DkLaw.C.B20220082305
