import DkLaw.Basic
import DkLaw.D.A20260074729

namespace DkLaw.C.B20250064405
open DkLaw

def extRefs_A20260074729_0 : List ExtParaRef := [⟨"§ 1", "A20260074729", "7 a", 0⟩, ⟨"§ 5, stk. 2", "A20260074729", "1 b", 0⟩, ⟨"§ 5, stk. 2", "A20260074729", "1 c", 0⟩, ⟨"§ 5, stk. 2", "A20260074729", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20260074729", "7 a", 3⟩]
def expectedExtFaults_A20260074729_0 : List ParaFault := []
theorem ext_verified_A20260074729_0 : checkExtParaRefsTo DkLaw.D.A20260074729.law extRefs_A20260074729_0 = expectedExtFaults_A20260074729_0 := by decide +kernel

end DkLaw.C.B20250064405
