import DkLaw.Basic
import DkLaw.D.A20250109929

namespace DkLaw.C.B20070155605
open DkLaw

def extRefs_A20250109929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250109929", "2", 3⟩]
def expectedExtFaults_A20250109929_0 : List ParaFault := []
theorem ext_verified_A20250109929_0 : checkExtParaRefsTo DkLaw.D.A20250109929.law extRefs_A20250109929_0 = expectedExtFaults_A20250109929_0 := by decide +kernel

end DkLaw.C.B20070155605
