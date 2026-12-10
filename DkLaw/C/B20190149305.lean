import DkLaw.Basic
import DkLaw.D.A20240006229

namespace DkLaw.C.B20190149305
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20240006229", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "30", 3⟩, ⟨"Indledning (hjemmel)", "A20240006229", "37", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "40", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "42", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

end DkLaw.C.B20190149305
