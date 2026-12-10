import DkLaw.Basic
import DkLaw.D.A20240006229

namespace DkLaw.C.B20190149205
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "34", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "35", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "37", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "45", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "53", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "58", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

end DkLaw.C.B20190149205
