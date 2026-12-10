import DkLaw.Basic
import DkLaw.D.A20250015229

namespace DkLaw.C.B20260039805
open DkLaw

def extRefs_A20250015229_0 : List ExtParaRef := [⟨"§ 4", "A20250015229", "28", 1⟩, ⟨"§ 4", "A20250015229", "28", 2⟩, ⟨"§ 8, stk. 1", "A20250015229", "13", 0⟩, ⟨"§ 8, stk. 1", "A20250015229", "14", 0⟩, ⟨"§ 11, stk. 1", "A20250015229", "32", 2⟩, ⟨"§ 11, stk. 3", "A20250015229", "20", 0⟩, ⟨"§ 11, stk. 3", "A20250015229", "26", 0⟩]
def expectedExtFaults_A20250015229_0 : List ParaFault := []
theorem ext_verified_A20250015229_0 : checkExtParaRefsTo DkLaw.D.A20250015229.law extRefs_A20250015229_0 = expectedExtFaults_A20250015229_0 := by decide +kernel

end DkLaw.C.B20260039805
