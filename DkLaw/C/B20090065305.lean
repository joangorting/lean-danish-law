import DkLaw.Basic
import DkLaw.D.A20240124429

namespace DkLaw.C.B20090065305
open DkLaw

def extRefs_A20240124429_0 : List ExtParaRef := [⟨"§ 1", "A20240124429", "3", 1⟩, ⟨"§ 1", "A20240124429", "3", 4⟩, ⟨"§ 2", "A20240124429", "3", 2⟩, ⟨"§ 2", "A20240124429", "3", 5⟩, ⟨"Indledning (hjemmel)", "A20240124429", "3", 3⟩]
def expectedExtFaults_A20240124429_0 : List ParaFault := []
theorem ext_verified_A20240124429_0 : checkExtParaRefsTo DkLaw.D.A20240124429.law extRefs_A20240124429_0 = expectedExtFaults_A20240124429_0 := by decide +kernel

end DkLaw.C.B20090065305
