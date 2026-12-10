import DkLaw.Basic
import DkLaw.D.A20260095329

namespace DkLaw.C.B20100044805
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 1, stk. 1", "A20260095329", "53 b", 0⟩, ⟨"§ 4, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 4, stk. 1", "A20260095329", "53 b", 0⟩, ⟨"§ 5", "A20260095329", "56 a", 1⟩, ⟨"§ 8, stk. 2", "A20260095329", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20260095329", "56 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260095329", "56 a", 8⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20100044805
