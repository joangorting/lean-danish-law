import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20190121729

namespace DkLaw.C.B20230013105
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 41, stk. 1", "A20140043329", "19", 0⟩, ⟨"§ 41, stk. 2", "A20140043329", "19", 0⟩, ⟨"§ 42, stk. 1", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 2", "A20190121729", "69", 1⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

end DkLaw.C.B20230013105
