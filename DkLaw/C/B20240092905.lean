import DkLaw.Basic
import DkLaw.D.A20250106529

namespace DkLaw.C.B20240092905
open DkLaw

def extRefs_A20250106529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250106529", "5 a", 1⟩]
def expectedExtFaults_A20250106529_0 : List ParaFault := []
theorem ext_verified_A20250106529_0 : checkExtParaRefsTo DkLaw.D.A20250106529.law extRefs_A20250106529_0 = expectedExtFaults_A20250106529_0 := by decide +kernel

end DkLaw.C.B20240092905
