import DkLaw.Basic
import DkLaw.D.A20260046529

namespace DkLaw.C.B20100133205
open DkLaw

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260046529", "2", 1⟩, ⟨"§ 1, stk. 2", "A20260046529", "20", 1⟩, ⟨"§ 2", "A20260046529", "2", 1⟩, ⟨"§ 3", "A20260046529", "21", 1⟩, ⟨"Indledning (hjemmel)", "A20260046529", "2", 5⟩, ⟨"Indledning (hjemmel)", "A20260046529", "21", 2⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

end DkLaw.C.B20100133205
