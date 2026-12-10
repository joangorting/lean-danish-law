import DkLaw.Basic
import DkLaw.D.A20240006229
import DkLaw.D.A20250003229

namespace DkLaw.C.B20250052305
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "26", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "30", 3⟩, ⟨"Indledning (hjemmel)", "A20240006229", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "34", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "53", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "53", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "53", 3⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250003229", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "36", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "37", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "37", 3⟩, ⟨"Indledning (hjemmel)", "A20250003229", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

end DkLaw.C.B20250052305
