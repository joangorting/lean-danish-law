import DkLaw.Basic
import DkLaw.D.A20250100129

namespace DkLaw.C.B20130038305
open DkLaw

def extRefs_A20250100129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250100129", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20250100129", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20250100129", "27", 3⟩]
def expectedExtFaults_A20250100129_0 : List ParaFault := []
theorem ext_verified_A20250100129_0 : checkExtParaRefsTo DkLaw.D.A20250100129.law extRefs_A20250100129_0 = expectedExtFaults_A20250100129_0 := by decide +kernel

end DkLaw.C.B20130038305
