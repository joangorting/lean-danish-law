import DkLaw.Basic
import DkLaw.D.A20170038030
import DkLaw.D.A20260028529

namespace DkLaw.C.A20240005329
open DkLaw

def extRefs_A20170038030_0 : List ExtParaRef := [⟨"§ 46 a, stk. 2", "A20170038030", "12", 0⟩, ⟨"§ 46 a, stk. 3", "A20170038030", "13", 0⟩]
def expectedExtFaults_A20170038030_0 : List ParaFault := []
theorem ext_verified_A20170038030_0 : checkExtParaRefsTo DkLaw.D.A20170038030.law extRefs_A20170038030_0 = expectedExtFaults_A20170038030_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 46, stk. 2", "A20260028529", "52 a", 2⟩, ⟨"§ 46, stk. 2", "A20260028529", "52 a", 3⟩, ⟨"§ 46, stk. 2", "A20260028529", "52 a", 4⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.A20240005329
