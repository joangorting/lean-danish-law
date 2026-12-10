import DkLaw.Basic
import DkLaw.D.A20250099429

namespace DkLaw.C.B20230081605
open DkLaw

def extRefs_A20250099429_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250099429", "9", 1⟩, ⟨"§ 4, stk. 1", "A20250099429", "9", 2⟩, ⟨"§ 11", "A20250099429", "18", 1⟩, ⟨"§ 20, stk. 1", "A20250099429", "27", 1⟩, ⟨"§ 20, stk. 2", "A20250099429", "27", 2⟩, ⟨"§ 21, stk. 1", "A20250099429", "25", 1⟩, ⟨"§ 22, stk. 2", "A20250099429", "58", 12⟩, ⟨"Indledning (hjemmel)", "A20250099429", "9", 6⟩, ⟨"Indledning (hjemmel)", "A20250099429", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20250099429", "11", 3⟩, ⟨"Indledning (hjemmel)", "A20250099429", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "20", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "56", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "58", 8⟩]
def expectedExtFaults_A20250099429_0 : List ParaFault := []
theorem ext_verified_A20250099429_0 : checkExtParaRefsTo DkLaw.D.A20250099429.law extRefs_A20250099429_0 = expectedExtFaults_A20250099429_0 := by decide +kernel

end DkLaw.C.B20230081605
