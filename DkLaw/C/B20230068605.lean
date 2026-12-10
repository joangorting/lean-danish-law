import DkLaw.Basic
import DkLaw.D.A20240006229
import DkLaw.D.A20250099429

namespace DkLaw.C.B20230068605
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "30", 3⟩, ⟨"Indledning (hjemmel)", "A20240006229", "31", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_A20250099429_0 : List ExtParaRef := [⟨"§ 9", "A20250099429", "2", 0⟩, ⟨"§ 10", "A20250099429", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "17", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "30", 4⟩, ⟨"Indledning (hjemmel)", "A20250099429", "31", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "45", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "53", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "53", 2⟩, ⟨"Indledning (hjemmel)", "A20250099429", "58", 8⟩]
def expectedExtFaults_A20250099429_0 : List ParaFault := []
theorem ext_verified_A20250099429_0 : checkExtParaRefsTo DkLaw.D.A20250099429.law extRefs_A20250099429_0 = expectedExtFaults_A20250099429_0 := by decide +kernel

end DkLaw.C.B20230068605
