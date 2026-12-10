import DkLaw.Basic
import DkLaw.D.A20260040229

namespace DkLaw.C.B20180063505
open DkLaw

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 13, stk. 4", "A20260040229", "78 a", 0⟩, ⟨"§ 29, stk. 1", "A20260040229", "146", 0⟩, ⟨"§ 29, stk. 4", "A20260040229", "150", 0⟩, ⟨"§ 29, stk. 4", "A20260040229", "152", 0⟩, ⟨"§ 29, stk. 4", "A20260040229", "162", 1⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.B20180063505
