import DkLaw.Basic
import DkLaw.D.A20240164730

namespace DkLaw.C.B20240173405
open DkLaw

def extRefs_A20240164730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240164730", "3", 2⟩]
def expectedExtFaults_A20240164730_0 : List ParaFault := []
theorem ext_verified_A20240164730_0 : checkExtParaRefsTo DkLaw.D.A20240164730.law extRefs_A20240164730_0 = expectedExtFaults_A20240164730_0 := by decide +kernel

end DkLaw.C.B20240173405
