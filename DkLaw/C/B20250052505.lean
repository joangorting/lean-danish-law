import DkLaw.Basic
import DkLaw.D.A20240006229
import DkLaw.D.A20250003229

namespace DkLaw.C.B20250052505
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "26", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "27", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "34", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "37", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "53", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "58", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "61", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250003229", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "32", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "34", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "36", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "37", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "37", 3⟩, ⟨"Indledning (hjemmel)", "A20250003229", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "40", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "48", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "50", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "51", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "54", 5⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

end DkLaw.C.B20250052505
