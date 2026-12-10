import DkLaw.Basic
import DkLaw.D.A20230176730

namespace DkLaw.C.B20250152505
open DkLaw

def extRefs_A20230176730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230176730", "20", 3⟩, ⟨"Indledning (hjemmel)", "A20230176730", "22", 1⟩]
def expectedExtFaults_A20230176730_0 : List ParaFault := []
theorem ext_verified_A20230176730_0 : checkExtParaRefsTo DkLaw.D.A20230176730.law extRefs_A20230176730_0 = expectedExtFaults_A20230176730_0 := by decide +kernel

end DkLaw.C.B20250152505
