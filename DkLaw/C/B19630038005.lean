import DkLaw.Basic
import DkLaw.D.A20230146129

namespace DkLaw.C.B19630038005
open DkLaw

def extRefs_A20230146129_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20230146129", "4", 1⟩]
def expectedExtFaults_A20230146129_0 : List ParaFault := []
theorem ext_verified_A20230146129_0 : checkExtParaRefsTo DkLaw.D.A20230146129.law extRefs_A20230146129_0 = expectedExtFaults_A20230146129_0 := by decide +kernel

end DkLaw.C.B19630038005
