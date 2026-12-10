import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20190121729

namespace DkLaw.C.B20230102405
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 37", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 15, stk. 3", "A20190121729", "69", 1⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

end DkLaw.C.B20230102405
