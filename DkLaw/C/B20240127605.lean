import DkLaw.Basic
import DkLaw.D.A20260066729

namespace DkLaw.C.B20240127605
open DkLaw

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260066729", "17", 0⟩, ⟨"§ 2, stk. 1", "A20260066729", "17 a", 0⟩, ⟨"§ 6, stk. 1", "A20260066729", "17", 0⟩, ⟨"§ 6, stk. 1", "A20260066729", "17 a", 0⟩, ⟨"§ 10, stk. 1", "A20260066729", "17", 0⟩, ⟨"§ 10, stk. 1", "A20260066729", "17 a", 0⟩, ⟨"§ 14", "A20260066729", "17", 0⟩, ⟨"§ 14", "A20260066729", "17 a", 0⟩, ⟨"§ 21, stk. 1", "A20260066729", "15", 3⟩, ⟨"Indledning (hjemmel)", "A20260066729", "15", 7⟩, ⟨"Indledning (hjemmel)", "A20260066729", "27", 4⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.B20240127605
