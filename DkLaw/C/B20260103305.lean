import DkLaw.Basic
import DkLaw.D.A20260079429

namespace DkLaw.C.B20260103305
open DkLaw

def extRefs_A20260079429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260079429", "69", 3⟩]
def expectedExtFaults_A20260079429_0 : List ParaFault := []
theorem ext_verified_A20260079429_0 : checkExtParaRefsTo DkLaw.D.A20260079429.law extRefs_A20260079429_0 = expectedExtFaults_A20260079429_0 := by decide +kernel

end DkLaw.C.B20260103305
