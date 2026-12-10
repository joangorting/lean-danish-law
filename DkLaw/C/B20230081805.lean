import DkLaw.Basic
import DkLaw.D.A20250099429

namespace DkLaw.C.B20230081805
open DkLaw

def extRefs_A20250099429_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250099429", "9", 1⟩, ⟨"§ 14", "A20250099429", "18", 1⟩, ⟨"§ 19, stk. 1", "A20250099429", "25", 1⟩, ⟨"§ 46, stk. 2", "A20250099429", "58", 12⟩, ⟨"Indledning (hjemmel)", "A20250099429", "9", 4⟩, ⟨"Indledning (hjemmel)", "A20250099429", "9", 6⟩, ⟨"Indledning (hjemmel)", "A20250099429", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20250099429", "11", 3⟩, ⟨"Indledning (hjemmel)", "A20250099429", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "20", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "25", 2⟩, ⟨"Indledning (hjemmel)", "A20250099429", "27", 3⟩, ⟨"Indledning (hjemmel)", "A20250099429", "27", 4⟩, ⟨"Indledning (hjemmel)", "A20250099429", "27", 5⟩, ⟨"Indledning (hjemmel)", "A20250099429", "56", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "58", 8⟩]
def expectedExtFaults_A20250099429_0 : List ParaFault := []
theorem ext_verified_A20250099429_0 : checkExtParaRefsTo DkLaw.D.A20250099429.law extRefs_A20250099429_0 = expectedExtFaults_A20250099429_0 := by decide +kernel

end DkLaw.C.B20230081805
