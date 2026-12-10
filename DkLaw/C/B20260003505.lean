import DkLaw.Basic
import DkLaw.D.A20260080829

namespace DkLaw.C.B20260003505
open DkLaw

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20260080829", "44", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "61", 4⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20260003505
