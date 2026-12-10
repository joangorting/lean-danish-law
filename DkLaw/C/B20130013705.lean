import DkLaw.Basic
import DkLaw.D.A20250099529

namespace DkLaw.C.B20130013705
open DkLaw

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250099529", "17", 0⟩, ⟨"§ 5, stk. 1", "A20250099529", "17", 1⟩, ⟨"§ 5, stk. 5", "A20250099529", "19", 0⟩, ⟨"§ 7", "A20250099529", "10", 0⟩, ⟨"§ 7", "A20250099529", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20250099529", "18", 0⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

end DkLaw.C.B20130013705
