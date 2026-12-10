import DkLaw.Basic
import DkLaw.D.A20240144930

namespace DkLaw.C.B20240154305
open DkLaw

def extRefs_A20240144930_0 : List ExtParaRef := [⟨"§ 1", "A20240144930", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20240144930", "4", 0⟩]
def expectedExtFaults_A20240144930_0 : List ParaFault := []
theorem ext_verified_A20240144930_0 : checkExtParaRefsTo DkLaw.D.A20240144930.law extRefs_A20240144930_0 = expectedExtFaults_A20240144930_0 := by decide +kernel

end DkLaw.C.B20240154305
