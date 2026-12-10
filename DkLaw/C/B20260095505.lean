import DkLaw.Basic
import DkLaw.D.A20250053729

namespace DkLaw.C.B20260095505
open DkLaw

def extRefs_A20250053729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250053729", "1", 1⟩, ⟨"§ 2, stk. 1", "A20250053729", "1", 2⟩, ⟨"§ 3", "A20250053729", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20250053729", "2", 5⟩]
def expectedExtFaults_A20250053729_0 : List ParaFault := []
theorem ext_verified_A20250053729_0 : checkExtParaRefsTo DkLaw.D.A20250053729.law extRefs_A20250053729_0 = expectedExtFaults_A20250053729_0 := by decide +kernel

end DkLaw.C.B20260095505
