import DkLaw.Basic
import DkLaw.D.A20250099429

namespace DkLaw.C.B20230081505
open DkLaw

def extRefs_A20250099429_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20250099429", "58", 12⟩, ⟨"Indledning (hjemmel)", "A20250099429", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "35", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "58", 8⟩, ⟨"Indledning (hjemmel)", "A20250099429", "58", 9⟩]
def expectedExtFaults_A20250099429_0 : List ParaFault := []
theorem ext_verified_A20250099429_0 : checkExtParaRefsTo DkLaw.D.A20250099429.law extRefs_A20250099429_0 = expectedExtFaults_A20250099429_0 := by decide +kernel

end DkLaw.C.B20230081505
