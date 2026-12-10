import DkLaw.Basic
import DkLaw.D.A20240006429

namespace DkLaw.C.B20240122405
open DkLaw

def extRefs_A20240006429_0 : List ExtParaRef := [⟨"§ 2", "A20240006429", "2", 1⟩, ⟨"§ 3", "A20240006429", "4", 4⟩, ⟨"§ 3", "A20240006429", "4", 5⟩, ⟨"§ 3", "A20240006429", "4", 6⟩, ⟨"Indledning (hjemmel)", "A20240006429", "4", 7⟩]
def expectedExtFaults_A20240006429_0 : List ParaFault := []
theorem ext_verified_A20240006429_0 : checkExtParaRefsTo DkLaw.D.A20240006429.law extRefs_A20240006429_0 = expectedExtFaults_A20240006429_0 := by decide +kernel

end DkLaw.C.B20240122405
