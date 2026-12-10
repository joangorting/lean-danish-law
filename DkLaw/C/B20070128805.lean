import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20070128805
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1", "A20250129829", "886", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "886", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20070128805
