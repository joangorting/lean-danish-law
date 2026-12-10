import DkLaw.Basic
import DkLaw.D.A20150123729

namespace DkLaw.C.B20040097305
open DkLaw

def extRefs_A20150123729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20150123729", "34 d", 0⟩, ⟨"§ 1, stk. 1", "A20150123729", "34 f", 0⟩]
def expectedExtFaults_A20150123729_0 : List ParaFault := []
theorem ext_verified_A20150123729_0 : checkExtParaRefsTo DkLaw.D.A20150123729.law extRefs_A20150123729_0 = expectedExtFaults_A20150123729_0 := by decide +kernel

end DkLaw.C.B20040097305
