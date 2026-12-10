import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20090135405
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129829", "102", 1⟩, ⟨"§ 2", "A20250129829", "102", 1⟩, ⟨"§ 2", "A20250129829", "102", 4⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 2", "A20250129829 § 102, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20090135405
