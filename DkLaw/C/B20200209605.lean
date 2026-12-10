import DkLaw.Basic
import DkLaw.D.A20260102429

namespace DkLaw.C.B20200209605
open DkLaw

def extRefs_A20260102429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260102429", "4 b", 2⟩, ⟨"§ 1, stk. 1", "A20260102429", "4 b", 1⟩, ⟨"§ 2", "A20260102429", "4 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260102429", "4 b", 2⟩]
def expectedExtFaults_A20260102429_0 : List ParaFault := []
theorem ext_verified_A20260102429_0 : checkExtParaRefsTo DkLaw.D.A20260102429.law extRefs_A20260102429_0 = expectedExtFaults_A20260102429_0 := by decide +kernel

end DkLaw.C.B20200209605
