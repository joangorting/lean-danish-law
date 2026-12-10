import DkLaw.Basic
import DkLaw.D.A20250003229

namespace DkLaw.C.B20240053705
open DkLaw

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250003229", "17", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "20", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "21", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "23", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "37", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "50", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "51", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

end DkLaw.C.B20240053705
