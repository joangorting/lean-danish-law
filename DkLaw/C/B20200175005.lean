import DkLaw.Basic
import DkLaw.D.A20090038430
import DkLaw.D.A20250099429

namespace DkLaw.C.B20200175005
open DkLaw

def extRefs_A20090038430_0 : List ExtParaRef := [⟨"§ 54, stk. 5", "A20090038430", "16", 0⟩]
def expectedExtFaults_A20090038430_0 : List ParaFault := []
theorem ext_verified_A20090038430_0 : checkExtParaRefsTo DkLaw.D.A20090038430.law extRefs_A20090038430_0 = expectedExtFaults_A20090038430_0 := by decide +kernel

def extRefs_A20250099429_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250099429", "28", 3⟩, ⟨"§ 55, stk. 3", "A20250099429", "58", 12⟩]
def expectedExtFaults_A20250099429_0 : List ParaFault := []
theorem ext_verified_A20250099429_0 : checkExtParaRefsTo DkLaw.D.A20250099429.law extRefs_A20250099429_0 = expectedExtFaults_A20250099429_0 := by decide +kernel

end DkLaw.C.B20200175005
