import DkLaw.Basic
import DkLaw.D.A20250003229

namespace DkLaw.C.B20160053605
open DkLaw

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250003229", "45", 3⟩, ⟨"Indledning (hjemmel)", "A20250003229", "56 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "58", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 b", 0⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

end DkLaw.C.B20160053605
