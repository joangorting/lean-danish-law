import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.A19861108014
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 3", "A20250129829", "73", 0⟩, ⟨"§ 5", "A20250129829", "780", 1⟩, ⟨"§ 7", "A20250129829", "733", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A19861108014
