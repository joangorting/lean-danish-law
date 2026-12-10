import DkLaw.Basic
import DkLaw.D.A20250100129

namespace DkLaw.C.B20190130505
open DkLaw

def extRefs_A20250100129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250100129", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20250100129", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20250100129", "24 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250100129", "24 d", 0⟩, ⟨"Indledning (hjemmel)", "A20250100129", "24 f", 0⟩, ⟨"Indledning (hjemmel)", "A20250100129", "24 g", 0⟩, ⟨"Indledning (hjemmel)", "A20250100129", "25", 4⟩]
def expectedExtFaults_A20250100129_0 : List ParaFault := []
theorem ext_verified_A20250100129_0 : checkExtParaRefsTo DkLaw.D.A20250100129.law extRefs_A20250100129_0 = expectedExtFaults_A20250100129_0 := by decide +kernel

end DkLaw.C.B20190130505
