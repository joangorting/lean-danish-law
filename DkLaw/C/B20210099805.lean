import DkLaw.Basic
import DkLaw.D.A20240006429

namespace DkLaw.C.B20210099805
open DkLaw

def extRefs_A20240006429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006429", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20240006429", "37 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240006429", "37 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240006429", "38", 4⟩]
def expectedExtFaults_A20240006429_0 : List ParaFault := []
theorem ext_verified_A20240006429_0 : checkExtParaRefsTo DkLaw.D.A20240006429.law extRefs_A20240006429_0 = expectedExtFaults_A20240006429_0 := by decide +kernel

end DkLaw.C.B20210099805
