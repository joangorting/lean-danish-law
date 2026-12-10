import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20210254905
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250129829", "110 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "103", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20210254905
