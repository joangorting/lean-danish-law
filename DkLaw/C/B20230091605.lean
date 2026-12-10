import DkLaw.Basic
import DkLaw.D.A20250100129

namespace DkLaw.C.B20230091605
open DkLaw

def extRefs_A20250100129_0 : List ExtParaRef := [⟨"§ 1", "A20250100129", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20250100129", "18", 2⟩]
def expectedExtFaults_A20250100129_0 : List ParaFault := []
theorem ext_verified_A20250100129_0 : checkExtParaRefsTo DkLaw.D.A20250100129.law extRefs_A20250100129_0 = expectedExtFaults_A20250100129_0 := by decide +kernel

end DkLaw.C.B20230091605
