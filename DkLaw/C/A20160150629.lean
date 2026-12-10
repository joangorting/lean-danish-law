import DkLaw.Basic
import DkLaw.D.A20260097529

namespace DkLaw.C.A20160150629
open DkLaw

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20260097529", "1", 0⟩, ⟨"§ 9, stk. 1", "A20260097529", "1", 0⟩, ⟨"§ 9, stk. 1", "A20260097529", "15", 0⟩, ⟨"§ 9, stk. 3", "A20260097529", "1", 0⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

end DkLaw.C.A20160150629
