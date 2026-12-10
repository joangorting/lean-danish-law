import DkLaw.Basic
import DkLaw.D.A20250100129

namespace DkLaw.C.B20250137905
open DkLaw

def extRefs_A20250100129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250100129", "25", 1⟩, ⟨"Indledning (hjemmel)", "A20250100129", "25", 4⟩, ⟨"Indledning (hjemmel)", "A20250100129", "25 b", 2⟩, ⟨"Indledning (hjemmel)", "A20250100129", "27", 3⟩]
def expectedExtFaults_A20250100129_0 : List ParaFault := []
theorem ext_verified_A20250100129_0 : checkExtParaRefsTo DkLaw.D.A20250100129.law extRefs_A20250100129_0 = expectedExtFaults_A20250100129_0 := by decide +kernel

end DkLaw.C.B20250137905
