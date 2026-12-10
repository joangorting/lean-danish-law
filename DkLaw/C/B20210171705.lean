import DkLaw.Basic
import DkLaw.D.A20260097529

namespace DkLaw.C.B20210171705
open DkLaw

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260097529", "1", 0⟩, ⟨"Indledning (hjemmel)", "A20260097529", "26", 7⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

end DkLaw.C.B20210171705
