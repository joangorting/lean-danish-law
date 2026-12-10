import DkLaw.Basic
import DkLaw.D.A20260046529

namespace DkLaw.C.B20260113105
open DkLaw

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260046529", "20", 1⟩, ⟨"§ 3", "A20260046529", "20", 1⟩, ⟨"§ 5", "A20260046529", "20", 1⟩, ⟨"§ 7, stk. 1", "A20260046529", "21", 1⟩, ⟨"§ 8, stk. 1", "A20260046529", "20", 1⟩, ⟨"§ 8, stk. 3", "A20260046529", "20", 1⟩, ⟨"§ 8, stk. 3", "A20260046529", "20", 2⟩, ⟨"§ 8, stk. 4", "A20260046529", "20", 1⟩, ⟨"§ 8, stk. 4", "A20260046529", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20260046529", "20", 4⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

end DkLaw.C.B20260113105
