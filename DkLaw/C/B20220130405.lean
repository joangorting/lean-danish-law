import DkLaw.Basic
import DkLaw.D.A20240006429

namespace DkLaw.C.B20220130405
open DkLaw

def extRefs_A20240006429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240006429", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20240006429", "4", 3⟩]
def expectedExtFaults_A20240006429_0 : List ParaFault := []
theorem ext_verified_A20240006429_0 : checkExtParaRefsTo DkLaw.D.A20240006429.law extRefs_A20240006429_0 = expectedExtFaults_A20240006429_0 := by decide +kernel

end DkLaw.C.B20220130405
