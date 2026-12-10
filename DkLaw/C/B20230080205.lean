import DkLaw.Basic
import DkLaw.D.A20260044229

namespace DkLaw.C.B20230080205
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20260044229", "17 c", 0⟩, ⟨"§ 8, stk. 1", "A20260044229", "18", 0⟩, ⟨"§ 8, stk. 1", "A20260044229", "6", 1⟩, ⟨"§ 8, stk. 1", "A20260044229", "7", 0⟩, ⟨"§ 8, stk. 1", "A20260044229", "12", 0⟩, ⟨"§ 22", "A20260044229", "17 c", 0⟩, ⟨"§ 22", "A20260044229", "18", 0⟩, ⟨"§ 24, stk. 2", "A20260044229", "17 c", 0⟩, ⟨"§ 24, stk. 2", "A20260044229", "18", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20230080205
