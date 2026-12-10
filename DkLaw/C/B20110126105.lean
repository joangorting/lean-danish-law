import DkLaw.Basic
import DkLaw.D.A20250003229

namespace DkLaw.C.B20110126105
open DkLaw

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250003229", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "38", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "50", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "52 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 5⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

end DkLaw.C.B20110126105
