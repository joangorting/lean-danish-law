import DkLaw.Basic
import DkLaw.D.A20190093529
import DkLaw.D.A20210006429

namespace DkLaw.C.A20060050030
open DkLaw

def extRefs_A20190093529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20190093529", "6", 0⟩]
def expectedExtFaults_A20190093529_0 : List ParaFault := []
theorem ext_verified_A20190093529_0 : checkExtParaRefsTo DkLaw.D.A20190093529.law extRefs_A20190093529_0 = expectedExtFaults_A20190093529_0 := by decide +kernel

def extRefs_A20210006429_0 : List ExtParaRef := [⟨"§ 4", "A20210006429", "6", 2⟩, ⟨"§ 4", "A20210006429", "22", 3⟩, ⟨"§ 5", "A20210006429", "7", 2⟩, ⟨"§ 5", "A20210006429", "22", 4⟩]
def expectedExtFaults_A20210006429_0 : List ParaFault := []
theorem ext_verified_A20210006429_0 : checkExtParaRefsTo DkLaw.D.A20210006429.law extRefs_A20210006429_0 = expectedExtFaults_A20210006429_0 := by decide +kernel

end DkLaw.C.A20060050030
