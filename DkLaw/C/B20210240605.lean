import DkLaw.Basic
import DkLaw.D.A20250045729

namespace DkLaw.C.B20210240605
open DkLaw

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "213", 1⟩, ⟨"Indledning (hjemmel)", "A20250045729", "548", 4⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

end DkLaw.C.B20210240605
