import DkLaw.Basic
import DkLaw.D.A20250069730

namespace DkLaw.C.B20260079505
open DkLaw

def extRefs_A20250069730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250069730", "13", 1⟩]
def expectedExtFaults_A20250069730_0 : List ParaFault := []
theorem ext_verified_A20250069730_0 : checkExtParaRefsTo DkLaw.D.A20250069730.law extRefs_A20250069730_0 = expectedExtFaults_A20250069730_0 := by decide +kernel

end DkLaw.C.B20260079505
