import DkLaw.Basic
import DkLaw.D.A20230146129

namespace DkLaw.C.B19630037205
open DkLaw

def extRefs_A20230146129_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20230146129", "3", 0⟩, ⟨"§ 7, stk. 1", "A20230146129", "2", 3⟩, ⟨"§ 8", "A20230146129", "4", 1⟩]
def expectedExtFaults_A20230146129_0 : List ParaFault := [⟨"§ 7, stk. 1", "A20230146129 § 2, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20230146129_0 : checkExtParaRefsTo DkLaw.D.A20230146129.law extRefs_A20230146129_0 = expectedExtFaults_A20230146129_0 := by decide +kernel

end DkLaw.C.B19630037205
