import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20260028529

namespace DkLaw.C.B20230003405
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 53, stk. 1", "A20140043329", "19", 0⟩, ⟨"§ 53, stk. 2", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 34", "A20260028529", "37", 0⟩, ⟨"§ 34", "A20260028529", "38", 0⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.B20230003405
