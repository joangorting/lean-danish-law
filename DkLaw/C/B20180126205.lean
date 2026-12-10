import DkLaw.Basic
import DkLaw.D.A20250099529

namespace DkLaw.C.B20180126205
open DkLaw

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250099529", "8", 0⟩, ⟨"§ 1, stk. 3", "A20250099529", "8", 1⟩, ⟨"§ 1, stk. 3", "A20250099529", "8 a", 0⟩, ⟨"§ 2, stk. 1", "A20250099529", "8", 1⟩, ⟨"§ 2, stk. 1", "A20250099529", "8", 3⟩, ⟨"§ 2, stk. 1", "A20250099529", "43", 0⟩, ⟨"§ 2, stk. 2", "A20250099529", "8", 1⟩, ⟨"§ 2, stk. 2", "A20250099529", "8", 3⟩, ⟨"§ 2, stk. 3", "A20250099529", "8", 6⟩, ⟨"§ 2, stk. 3", "A20250099529", "8 a", 0⟩, ⟨"§ 3, stk. 1", "A20250099529", "8", 1⟩, ⟨"§ 3, stk. 1", "A20250099529", "8", 2⟩, ⟨"§ 3, stk. 1", "A20250099529", "8", 3⟩, ⟨"§ 3, stk. 2", "A20250099529", "8", 1⟩, ⟨"§ 3, stk. 2", "A20250099529", "8", 2⟩, ⟨"§ 3, stk. 2", "A20250099529", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20250099529", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20250099529", "8", 3⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

end DkLaw.C.B20180126205
