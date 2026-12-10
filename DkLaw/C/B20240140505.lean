import DkLaw.Basic
import DkLaw.D.A20250033129

namespace DkLaw.C.B20240140505
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 7, stk. 3", "A20250033129", "117", 1⟩, ⟨"§ 7, stk. 3", "A20250033129", "115", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

end DkLaw.C.B20240140505
