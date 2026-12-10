import DkLaw.Basic
import DkLaw.D.A20060066729

namespace DkLaw.C.B20050012905
open DkLaw

def extRefs_A20060066729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20060066729", "1", 0⟩]
def expectedExtFaults_A20060066729_0 : List ParaFault := []
theorem ext_verified_A20060066729_0 : checkExtParaRefsTo DkLaw.D.A20060066729.law extRefs_A20060066729_0 = expectedExtFaults_A20060066729_0 := by decide +kernel

end DkLaw.C.B20050012905
