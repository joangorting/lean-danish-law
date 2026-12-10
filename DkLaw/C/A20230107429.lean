import DkLaw.Basic
import DkLaw.D.A20260066929

namespace DkLaw.C.A20230107429
open DkLaw

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20260066929", "28", 2⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := []
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

end DkLaw.C.A20230107429
