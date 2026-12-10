import DkLaw.Basic
import DkLaw.D.A20240006229
import DkLaw.D.A20250003229

namespace DkLaw.C.B20250052405
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20240006229", "26", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "34", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "47", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "53", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "58", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "61", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66", 3⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250003229", "28", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "32", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "35", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "37", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "45", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "45", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "50", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "51", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

end DkLaw.C.B20250052405
