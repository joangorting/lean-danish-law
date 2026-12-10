import DkLaw.Basic
import DkLaw.D.A20250033129

namespace DkLaw.C.B20100111905
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250033129", "70", 2⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

end DkLaw.C.B20100111905
