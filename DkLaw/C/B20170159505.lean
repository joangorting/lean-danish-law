import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20170159505
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 2", "A20260054429", "69", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "69", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 7⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20170159505
