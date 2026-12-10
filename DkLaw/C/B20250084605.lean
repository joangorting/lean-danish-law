import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20240092729

namespace DkLaw.C.B20250084605
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240043529", "80", 1⟩, ⟨"§ 1, stk. 3", "A20240043529", "80", 1⟩, ⟨"§ 1, stk. 4", "A20240043529", "80", 1⟩, ⟨"§ 2, stk. 2", "A20240043529", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20240043529", "80", 4⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20240092729", "21", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20250084605
