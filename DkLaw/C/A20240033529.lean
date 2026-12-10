import DkLaw.Basic
import DkLaw.D.A20080090729
import DkLaw.D.A20240124429

namespace DkLaw.C.A20240033529
open DkLaw

def extRefs_A20080090729_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20080090729", "5", 1⟩]
def expectedExtFaults_A20080090729_0 : List ParaFault := []
theorem ext_verified_A20080090729_0 : checkExtParaRefsTo DkLaw.D.A20080090729.law extRefs_A20080090729_0 = expectedExtFaults_A20080090729_0 := by decide +kernel

def extRefs_A20240124429_0 : List ExtParaRef := [⟨"§ 10, stk. 3", "A20240124429", "1", 1⟩]
def expectedExtFaults_A20240124429_0 : List ParaFault := []
theorem ext_verified_A20240124429_0 : checkExtParaRefsTo DkLaw.D.A20240124429.law extRefs_A20240124429_0 = expectedExtFaults_A20240124429_0 := by decide +kernel

end DkLaw.C.A20240033529
