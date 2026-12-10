import DkLaw.Basic
import DkLaw.D.A20260038829

namespace DkLaw.C.B20250079805
open DkLaw

def extRefs_A20260038829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260038829", "2", 1⟩, ⟨"§ 1, stk. 2", "A20260038829", "33", 0⟩, ⟨"§ 5, stk. 1", "A20260038829", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20260038829", "2", 2⟩]
def expectedExtFaults_A20260038829_0 : List ParaFault := []
theorem ext_verified_A20260038829_0 : checkExtParaRefsTo DkLaw.D.A20260038829.law extRefs_A20260038829_0 = expectedExtFaults_A20260038829_0 := by decide +kernel

end DkLaw.C.B20250079805
