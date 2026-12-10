import DkLaw.Basic
import DkLaw.D.B20240078705

namespace DkLaw.C.B20200117405
open DkLaw

def extRefs_B20240078705_0 : List ExtParaRef := [⟨"§ 13, stk. 2", "B20240078705", "21", 3⟩]
def expectedExtFaults_B20240078705_0 : List ParaFault := []
theorem ext_verified_B20240078705_0 : checkExtParaRefsTo DkLaw.D.B20240078705.law extRefs_B20240078705_0 = expectedExtFaults_B20240078705_0 := by decide +kernel

end DkLaw.C.B20200117405
