import DkLaw.Basic
import DkLaw.D.B20250094305

namespace DkLaw.C.B20240140305
open DkLaw

def extRefs_B20250094305_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "B20250094305", "84", 0⟩, ⟨"§ 2, stk. 4", "B20250094305", "86", 0⟩, ⟨"§ 6, stk. 10", "B20250094305", "83", 2⟩]
def expectedExtFaults_B20250094305_0 : List ParaFault := []
theorem ext_verified_B20250094305_0 : checkExtParaRefsTo DkLaw.D.B20250094305.law extRefs_B20250094305_0 = expectedExtFaults_B20250094305_0 := by decide +kernel

end DkLaw.C.B20240140305
