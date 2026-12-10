import DkLaw.Basic
import DkLaw.D.A20250003229

namespace DkLaw.C.B20200009905
open DkLaw

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250003229", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

end DkLaw.C.B20200009905
