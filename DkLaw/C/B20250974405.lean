import DkLaw.Basic
import DkLaw.D.A20250110729

namespace DkLaw.C.B20250974405
open DkLaw

def extRefs_A20250110729_0 : List ExtParaRef := [⟨"§ 7, stk. 12", "A20250110729", "5 a", 0⟩]
def expectedExtFaults_A20250110729_0 : List ParaFault := []
theorem ext_verified_A20250110729_0 : checkExtParaRefsTo DkLaw.D.A20250110729.law extRefs_A20250110729_0 = expectedExtFaults_A20250110729_0 := by decide +kernel

end DkLaw.C.B20250974405
