import DkLaw.Basic
import DkLaw.D.A20260066729

namespace DkLaw.C.B20260114505
open DkLaw

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260066729", "48", 1⟩, ⟨"§ 1, stk. 1", "A20260066729", "48", 2⟩, ⟨"§ 1, stk. 2", "A20260066729", "55", 0⟩, ⟨"§ 1, stk. 2", "A20260066729", "56", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.B20260114505
