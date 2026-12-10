import DkLaw.Basic
import DkLaw.D.A20260096829

namespace DkLaw.C.B20250160205
open DkLaw

def extRefs_A20260096829_0 : List ExtParaRef := [⟨"§ 13", "A20260096829", "18", 1⟩, ⟨"§ 13", "A20260096829", "18", 2⟩, ⟨"§ 16, stk. 1", "A20260096829", "18", 1⟩, ⟨"§ 16, stk. 1", "A20260096829", "18", 2⟩]
def expectedExtFaults_A20260096829_0 : List ParaFault := []
theorem ext_verified_A20260096829_0 : checkExtParaRefsTo DkLaw.D.A20260096829.law extRefs_A20260096829_0 = expectedExtFaults_A20260096829_0 := by decide +kernel

end DkLaw.C.B20250160205
