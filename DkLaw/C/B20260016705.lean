import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20260016705
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250129829", "155", 1⟩, ⟨"§ 4, stk. 2", "A20250129829", "155", 1⟩, ⟨"Indledning (hjemmel)", "A20250129829", "159 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250129829", "159 a", 3⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20260016705
