import DkLaw.Basic
import DkLaw.D.A20250154129

namespace DkLaw.C.B20030103605
open DkLaw

def extRefs_A20250154129_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20250154129", "2", 1⟩]
def expectedExtFaults_A20250154129_0 : List ParaFault := []
theorem ext_verified_A20250154129_0 : checkExtParaRefsTo DkLaw.D.A20250154129.law extRefs_A20250154129_0 = expectedExtFaults_A20250154129_0 := by decide +kernel

end DkLaw.C.B20030103605
