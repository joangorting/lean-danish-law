import DkLaw.Basic
import DkLaw.D.A20250028129

namespace DkLaw.C.B20240001905
open DkLaw

def extRefs_A20250028129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250028129", "28", 0⟩]
def expectedExtFaults_A20250028129_0 : List ParaFault := []
theorem ext_verified_A20250028129_0 : checkExtParaRefsTo DkLaw.D.A20250028129.law extRefs_A20250028129_0 = expectedExtFaults_A20250028129_0 := by decide +kernel

end DkLaw.C.B20240001905
