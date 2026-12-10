import DkLaw.Basic
import DkLaw.D.A20230146129

namespace DkLaw.C.A20240020029
open DkLaw

def extRefs_A20230146129_0 : List ExtParaRef := [⟨"§ 3 a, stk. 2", "A20230146129", "10", 2⟩, ⟨"§ 3 a, stk. 2", "A20230146129", "10", 3⟩]
def expectedExtFaults_A20230146129_0 : List ParaFault := []
theorem ext_verified_A20230146129_0 : checkExtParaRefsTo DkLaw.D.A20230146129.law extRefs_A20230146129_0 = expectedExtFaults_A20230146129_0 := by decide +kernel

end DkLaw.C.A20240020029
