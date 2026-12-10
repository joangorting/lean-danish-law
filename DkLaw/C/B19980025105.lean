import DkLaw.Basic
import DkLaw.D.A20240123029

namespace DkLaw.C.B19980025105
open DkLaw

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240123029", "20", 1⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := []
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

end DkLaw.C.B19980025105
