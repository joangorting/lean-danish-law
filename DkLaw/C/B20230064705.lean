import DkLaw.Basic
import DkLaw.D.A20250099429

namespace DkLaw.C.B20230064705
open DkLaw

def extRefs_A20250099429_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20250099429", "25", 1⟩, ⟨"§ 10", "A20250099429", "2", 0⟩, ⟨"§ 13, stk. 2", "A20250099429", "30", 1⟩, ⟨"§ 16, stk. 2", "A20250099429", "30", 1⟩, ⟨"§ 35, stk. 4", "A20250099429", "58", 12⟩, ⟨"§ 37", "A20250099429", "30", 1⟩, ⟨"§ 37", "A20250099429", "18", 0⟩, ⟨"§ 37", "A20250099429", "34", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "9", 4⟩, ⟨"Indledning (hjemmel)", "A20250099429", "9", 5⟩, ⟨"Indledning (hjemmel)", "A20250099429", "9", 6⟩, ⟨"Indledning (hjemmel)", "A20250099429", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20250099429", "11", 3⟩, ⟨"Indledning (hjemmel)", "A20250099429", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "21", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20250099429", "25", 2⟩, ⟨"Indledning (hjemmel)", "A20250099429", "27", 3⟩, ⟨"Indledning (hjemmel)", "A20250099429", "27", 4⟩, ⟨"Indledning (hjemmel)", "A20250099429", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "30", 2⟩, ⟨"Indledning (hjemmel)", "A20250099429", "30", 4⟩, ⟨"Indledning (hjemmel)", "A20250099429", "31", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "53", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "58", 8⟩, ⟨"Indledning (hjemmel)", "A20250099429", "58", 9⟩, ⟨"Indledning (hjemmel)", "A20250099429", "58", 12⟩, ⟨"Indledning (hjemmel)", "A20250099429", "58", 13⟩]
def expectedExtFaults_A20250099429_0 : List ParaFault := []
theorem ext_verified_A20250099429_0 : checkExtParaRefsTo DkLaw.D.A20250099429.law extRefs_A20250099429_0 = expectedExtFaults_A20250099429_0 := by decide +kernel

end DkLaw.C.B20230064705
