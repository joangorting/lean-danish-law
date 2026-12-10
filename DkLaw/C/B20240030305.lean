import DkLaw.Basic
import DkLaw.D.A20120054730

namespace DkLaw.C.B20240030305
open DkLaw

def extRefs_A20120054730_0 : List ExtParaRef := [⟨"§ 1", "A20120054730", "9", 0⟩, ⟨"§ 1", "A20120054730", "11", 0⟩, ⟨"Indledning (hjemmel)", "A20120054730", "12", 0⟩]
def expectedExtFaults_A20120054730_0 : List ParaFault := []
theorem ext_verified_A20120054730_0 : checkExtParaRefsTo DkLaw.D.A20120054730.law extRefs_A20120054730_0 = expectedExtFaults_A20120054730_0 := by decide +kernel

end DkLaw.C.B20240030305
