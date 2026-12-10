import DkLaw.Basic
import DkLaw.D.A20260072330

namespace DkLaw.C.B20260074305
open DkLaw

def extRefs_A20260072330_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260072330", "16", 1⟩, ⟨"§ 2, stk. 1", "A20260072330", "16", 2⟩, ⟨"§ 3, stk. 1", "A20260072330", "3", 0⟩, ⟨"§ 5", "A20260072330", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20260072330", "16", 0⟩]
def expectedExtFaults_A20260072330_0 : List ParaFault := []
theorem ext_verified_A20260072330_0 : checkExtParaRefsTo DkLaw.D.A20260072330.law extRefs_A20260072330_0 = expectedExtFaults_A20260072330_0 := by decide +kernel

end DkLaw.C.B20260074305
