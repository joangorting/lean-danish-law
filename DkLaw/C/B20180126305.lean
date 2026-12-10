import DkLaw.Basic
import DkLaw.D.A20250099529

namespace DkLaw.C.B20180126305
open DkLaw

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20250099529", "8 a", 0⟩, ⟨"§ 6", "A20250099529", "43", 1⟩, ⟨"§ 9, stk. 1", "A20250099529", "44", 2⟩, ⟨"§ 9, stk. 2", "A20250099529", "7", 2⟩, ⟨"§ 9, stk. 2", "A20250099529", "7", 3⟩, ⟨"§ 9, stk. 3", "A20250099529", "7", 2⟩, ⟨"§ 9, stk. 3", "A20250099529", "7", 3⟩, ⟨"§ 10, stk. 1", "A20250099529", "43", 2⟩, ⟨"§ 10, stk. 1", "A20250099529", "46", 1⟩, ⟨"Indledning (hjemmel)", "A20250099529", "8 a", 1⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

end DkLaw.C.B20180126305
