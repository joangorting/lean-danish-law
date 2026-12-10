import DkLaw.Basic
import DkLaw.D.A20260044229

namespace DkLaw.C.B20260061105
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20260044229", "37", 0⟩, ⟨"§ 3", "A20260044229", "77", 1⟩, ⟨"§ 3", "A20260044229", "77", 2⟩, ⟨"§ 7, stk. 5", "A20260044229", "81", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "78 a", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20260061105
