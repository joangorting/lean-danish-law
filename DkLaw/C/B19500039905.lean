import DkLaw.Basic
import DkLaw.D.A19500020530

namespace DkLaw.C.B19500039905
open DkLaw

def extRefs_A19500020530_0 : List ExtParaRef := [⟨"§ 1", "A19500020530", "1", 0⟩]
def expectedExtFaults_A19500020530_0 : List ParaFault := []
theorem ext_verified_A19500020530_0 : checkExtParaRefsTo DkLaw.D.A19500020530.law extRefs_A19500020530_0 = expectedExtFaults_A19500020530_0 := by decide +kernel

end DkLaw.C.B19500039905
