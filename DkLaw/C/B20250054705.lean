import DkLaw.Basic
import DkLaw.D.A20230040730

namespace DkLaw.C.B20250054705
open DkLaw

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230040730", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "28", 3⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

end DkLaw.C.B20250054705
