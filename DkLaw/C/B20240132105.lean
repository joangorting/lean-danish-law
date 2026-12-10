import DkLaw.Basic
import DkLaw.D.A20250003229

namespace DkLaw.C.B20240132105
open DkLaw

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"§ 41, stk. 4", "A20250003229", "60", 5⟩, ⟨"Indledning (hjemmel)", "A20250003229", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "32", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "36", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "37", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "48", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "50", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "51", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "54", 5⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

end DkLaw.C.B20240132105
