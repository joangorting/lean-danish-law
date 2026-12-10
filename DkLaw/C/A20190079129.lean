import DkLaw.Basic
import DkLaw.D.A20230039529
import DkLaw.D.A20260097529

namespace DkLaw.C.A20190079129
open DkLaw

def extRefs_A20230039529_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20230039529", "15", 0⟩]
def expectedExtFaults_A20230039529_0 : List ParaFault := []
theorem ext_verified_A20230039529_0 : checkExtParaRefsTo DkLaw.D.A20230039529.law extRefs_A20230039529_0 = expectedExtFaults_A20230039529_0 := by decide +kernel

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 4 c, stk. 1", "A20260097529", "25", 0⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

end DkLaw.C.A20190079129
