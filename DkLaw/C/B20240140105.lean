import DkLaw.Basic
import DkLaw.D.B20240140305

namespace DkLaw.C.B20240140105
open DkLaw

def extRefs_B20240140305_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "B20240140305", "6", 4⟩]
def expectedExtFaults_B20240140305_0 : List ParaFault := []
theorem ext_verified_B20240140305_0 : checkExtParaRefsTo DkLaw.D.B20240140305.law extRefs_B20240140305_0 = expectedExtFaults_B20240140305_0 := by decide +kernel

end DkLaw.C.B20240140105
