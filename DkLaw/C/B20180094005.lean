import DkLaw.Basic
import DkLaw.D.A20240006229

namespace DkLaw.C.B20180094005
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "34", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "34 b", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "34 c", 3⟩, ⟨"Indledning (hjemmel)", "A20240006229", "47", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "58", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "61", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

end DkLaw.C.B20180094005
