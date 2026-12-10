import DkLaw.Basic
import DkLaw.D.A20260066729

namespace DkLaw.C.A20260066829
open DkLaw

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260066729", "55", 0⟩, ⟨"§ 3, stk. 2", "A20260066729", "58 c", 0⟩, ⟨"§ 3, stk. 4", "A20260066729", "61", 0⟩, ⟨"§ 7, stk. 3", "A20260066729", "9", 0⟩, ⟨"§ 9, stk. 4", "A20260066729", "48", 1⟩, ⟨"§ 9, stk. 4", "A20260066729", "48", 2⟩, ⟨"§ 9, stk. 4", "A20260066729", "48", 3⟩, ⟨"§ 9, stk. 4", "A20260066729", "48", 4⟩, ⟨"§ 9, stk. 4", "A20260066729", "48", 5⟩, ⟨"§ 9, stk. 4", "A20260066729", "88", 0⟩, ⟨"§ 9, stk. 4", "A20260066729", "58 a", 0⟩, ⟨"§ 9, stk. 4", "A20260066729", "58 b", 0⟩, ⟨"§ 9, stk. 4", "A20260066729", "55", 0⟩, ⟨"§ 15, stk. 3", "A20260066729", "9", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.A20260066829
