import DkLaw.Basic
import DkLaw.D.A20250099529

namespace DkLaw.C.B20130013605
open DkLaw

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250099529", "12", 0⟩, ⟨"§ 2, stk. 2", "A20250099529", "13", 0⟩, ⟨"§ 2, stk. 4", "A20250099529", "41", 4⟩, ⟨"Indledning (hjemmel)", "A20250099529", "77", 0⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

end DkLaw.C.B20130013605
