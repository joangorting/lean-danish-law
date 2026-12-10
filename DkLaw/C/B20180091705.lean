import DkLaw.Basic
import DkLaw.D.A20260095329

namespace DkLaw.C.B20180091705
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260095329", "42 a", 5⟩, ⟨"§ 1, stk. 2", "A20260095329", "42 a", 7⟩, ⟨"§ 1, stk. 2", "A20260095329", "42 a", 8⟩, ⟨"§ 2, stk. 1", "A20260095329", "42 a", 5⟩, ⟨"§ 4, stk. 3", "A20260095329", "42 a", 7⟩, ⟨"§ 4, stk. 3", "A20260095329", "42 a", 8⟩, ⟨"Indledning (hjemmel)", "A20260095329", "42 m", 3⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20180091705
