import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20260011829

namespace DkLaw.C.B20260105505
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20240043529", "77", 0⟩, ⟨"Indledning (hjemmel)", "A20240043529", "80", 5⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011829", "46", 2⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20260105505
