import DkLaw.Basic
import DkLaw.D.A20250099529

namespace DkLaw.C.B20150166905
open DkLaw

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250099529", "2", 2⟩, ⟨"§ 1, stk. 2", "A20250099529", "2 a", 1⟩, ⟨"§ 1, stk. 2", "A20250099529", "2 a", 2⟩, ⟨"§ 1, stk. 2", "A20250099529", "2 a", 3⟩, ⟨"§ 1, stk. 2", "A20250099529", "2", 1⟩, ⟨"§ 1, stk. 2", "A20250099529", "2 a", 0⟩, ⟨"§ 3", "A20250099529", "42", 2⟩, ⟨"Indledning (hjemmel)", "A20250099529", "42", 5⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

end DkLaw.C.B20150166905
