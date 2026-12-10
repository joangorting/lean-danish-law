import DkLaw.Basic
import DkLaw.D.A20260080829

namespace DkLaw.C.B20030113305
open DkLaw

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260080829", "47", 0⟩, ⟨"§ 12, stk. 1", "A20260080829", "47", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20030113305
