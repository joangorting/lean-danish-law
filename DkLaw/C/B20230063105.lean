import DkLaw.Basic
import DkLaw.D.A20250099429

namespace DkLaw.C.B20230063105
open DkLaw

def extRefs_A20250099429_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20250099429", "58", 12⟩, ⟨"Indledning (hjemmel)", "A20250099429", "27", 3⟩, ⟨"Indledning (hjemmel)", "A20250099429", "27", 4⟩, ⟨"Indledning (hjemmel)", "A20250099429", "58", 8⟩]
def expectedExtFaults_A20250099429_0 : List ParaFault := []
theorem ext_verified_A20250099429_0 : checkExtParaRefsTo DkLaw.D.A20250099429.law extRefs_A20250099429_0 = expectedExtFaults_A20250099429_0 := by decide +kernel

end DkLaw.C.B20230063105
