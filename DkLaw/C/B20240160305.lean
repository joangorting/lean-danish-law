import DkLaw.Basic
import DkLaw.D.A20250100129

namespace DkLaw.C.B20240160305
open DkLaw

def extRefs_A20250100129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250100129", "9", 6⟩, ⟨"Indledning (hjemmel)", "A20250100129", "20", 4⟩, ⟨"Indledning (hjemmel)", "A20250100129", "20", 5⟩, ⟨"Indledning (hjemmel)", "A20250100129", "24 f", 2⟩, ⟨"Indledning (hjemmel)", "A20250100129", "25 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250100129", "25 b", 2⟩, ⟨"Indledning (hjemmel)", "A20250100129", "25 c", 0⟩, ⟨"Indledning (hjemmel)", "A20250100129", "27", 3⟩]
def expectedExtFaults_A20250100129_0 : List ParaFault := []
theorem ext_verified_A20250100129_0 : checkExtParaRefsTo DkLaw.D.A20250100129.law extRefs_A20250100129_0 = expectedExtFaults_A20250100129_0 := by decide +kernel

end DkLaw.C.B20240160305
