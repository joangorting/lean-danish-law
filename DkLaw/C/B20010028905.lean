import DkLaw.Basic
import DkLaw.D.A20260044229

namespace DkLaw.C.B20010028905
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 51, stk. 1", "A20260044229", "81", 0⟩, ⟨"§ 51, stk. 2", "A20260044229", "74", 0⟩, ⟨"§ 51, stk. 2", "A20260044229", "81", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20010028905
