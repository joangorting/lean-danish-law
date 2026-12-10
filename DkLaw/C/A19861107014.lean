import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.A19861107014
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 12", "A20250129829", "733", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A19861107014
