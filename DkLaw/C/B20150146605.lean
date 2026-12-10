import DkLaw.Basic
import DkLaw.D.A20250100129

namespace DkLaw.C.B20150146605
open DkLaw

def extRefs_A20250100129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250100129", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20250100129", "24 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250100129", "25", 4⟩, ⟨"Indledning (hjemmel)", "A20250100129", "25 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250100129", "25 b", 2⟩, ⟨"Indledning (hjemmel)", "A20250100129", "27", 3⟩, ⟨"Indledning (hjemmel)", "A20250100129", "28", 5⟩]
def expectedExtFaults_A20250100129_0 : List ParaFault := []
theorem ext_verified_A20250100129_0 : checkExtParaRefsTo DkLaw.D.A20250100129.law extRefs_A20250100129_0 = expectedExtFaults_A20250100129_0 := by decide +kernel

end DkLaw.C.B20150146605
