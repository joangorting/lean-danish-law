import DkLaw.Basic
import DkLaw.D.A20250099429

namespace DkLaw.C.B20230081705
open DkLaw

def extRefs_A20250099429_0 : List ExtParaRef := [⟨"§ 4", "A20250099429", "25", 0⟩, ⟨"§ 33, stk. 2", "A20250099429", "58", 12⟩, ⟨"Indledning (hjemmel)", "A20250099429", "25", 2⟩, ⟨"Indledning (hjemmel)", "A20250099429", "26", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "53", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "53", 2⟩, ⟨"Indledning (hjemmel)", "A20250099429", "56", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "58", 8⟩, ⟨"Indledning (hjemmel)", "A20250099429", "58", 10⟩]
def expectedExtFaults_A20250099429_0 : List ParaFault := []
theorem ext_verified_A20250099429_0 : checkExtParaRefsTo DkLaw.D.A20250099429.law extRefs_A20250099429_0 = expectedExtFaults_A20250099429_0 := by decide +kernel

end DkLaw.C.B20230081705
