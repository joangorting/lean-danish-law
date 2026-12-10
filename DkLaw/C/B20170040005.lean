import DkLaw.Basic
import DkLaw.D.A20260080829

namespace DkLaw.C.B20170040005
open DkLaw

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260080829", "44", 0⟩, ⟨"§ 1, stk. 3", "A20260080829", "52", 0⟩, ⟨"§ 3", "A20260080829", "47", 2⟩, ⟨"§ 5", "A20260080829", "47", 2⟩, ⟨"§ 13, stk. 1", "A20260080829", "101", 0⟩, ⟨"§ 13, stk. 1", "A20260080829", "102", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20170040005
