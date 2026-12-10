import DkLaw.Basic
import DkLaw.D.A20250175130

namespace DkLaw.C.B20260080905
open DkLaw

def extRefs_A20250175130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250175130", "1", 0⟩]
def expectedExtFaults_A20250175130_0 : List ParaFault := []
theorem ext_verified_A20250175130_0 : checkExtParaRefsTo DkLaw.D.A20250175130.law extRefs_A20250175130_0 = expectedExtFaults_A20250175130_0 := by decide +kernel

end DkLaw.C.B20260080905
