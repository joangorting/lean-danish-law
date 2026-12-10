import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20090136805
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1", "A20250129829", "76", 3⟩, ⟨"§ 1", "A20250129829", "76", 5⟩, ⟨"§ 9, stk. 2", "A20250129829", "94", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 1", "A20250129829 § 76, stk. 3", "stk_out_of_range"⟩, ⟨"§ 1", "A20250129829 § 76, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20090136805
