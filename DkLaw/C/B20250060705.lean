import DkLaw.Basic
import DkLaw.D.A20240006229
import DkLaw.D.A20250099429

namespace DkLaw.C.B20250060705
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "58", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "58", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "64", 0⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_A20250099429_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20250099429", "25", 1⟩, ⟨"§ 37, stk. 2", "A20250099429", "30", 1⟩, ⟨"§ 40, stk. 2", "A20250099429", "30", 1⟩, ⟨"§ 71, stk. 4", "A20250099429", "58", 12⟩, ⟨"Indledning (hjemmel)", "A20250099429", "9", 4⟩, ⟨"Indledning (hjemmel)", "A20250099429", "9", 5⟩, ⟨"Indledning (hjemmel)", "A20250099429", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20250099429", "11", 3⟩, ⟨"Indledning (hjemmel)", "A20250099429", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "21", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20250099429", "25", 2⟩, ⟨"Indledning (hjemmel)", "A20250099429", "27", 3⟩, ⟨"Indledning (hjemmel)", "A20250099429", "27", 4⟩, ⟨"Indledning (hjemmel)", "A20250099429", "27", 5⟩, ⟨"Indledning (hjemmel)", "A20250099429", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "30", 4⟩, ⟨"Indledning (hjemmel)", "A20250099429", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "34", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "45", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "58", 8⟩, ⟨"Indledning (hjemmel)", "A20250099429", "58", 9⟩]
def expectedExtFaults_A20250099429_0 : List ParaFault := []
theorem ext_verified_A20250099429_0 : checkExtParaRefsTo DkLaw.D.A20250099429.law extRefs_A20250099429_0 = expectedExtFaults_A20250099429_0 := by decide +kernel

end DkLaw.C.B20250060705
