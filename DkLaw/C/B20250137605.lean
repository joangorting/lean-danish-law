import DkLaw.Basic
import DkLaw.D.A20260066729

namespace DkLaw.C.B20250137605
open DkLaw

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260066729", "7", 1⟩, ⟨"§ 11, stk. 3", "A20260066729", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260066729", "9", 5⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.B20250137605
