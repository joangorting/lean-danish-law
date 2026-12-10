import DkLaw.Basic
import DkLaw.D.A20220126730
import DkLaw.D.A20230039529

namespace DkLaw.C.B20230005505
open DkLaw

def extRefs_A20220126730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220126730", "11", 5⟩]
def expectedExtFaults_A20220126730_0 : List ParaFault := []
theorem ext_verified_A20220126730_0 : checkExtParaRefsTo DkLaw.D.A20220126730.law extRefs_A20220126730_0 = expectedExtFaults_A20220126730_0 := by decide +kernel

def extRefs_A20230039529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230039529", "7", 3⟩, ⟨"§ 1, stk. 2", "A20230039529", "7", 3⟩]
def expectedExtFaults_A20230039529_0 : List ParaFault := []
theorem ext_verified_A20230039529_0 : checkExtParaRefsTo DkLaw.D.A20230039529.law extRefs_A20230039529_0 = expectedExtFaults_A20230039529_0 := by decide +kernel

end DkLaw.C.B20230005505
