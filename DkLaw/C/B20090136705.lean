import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20090136705
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20250129829", "76", 1⟩, ⟨"§ 13, stk. 1", "A20250129829", "76", 3⟩, ⟨"§ 15, stk. 1", "A20250129829", "76", 3⟩, ⟨"§ 15, stk. 3", "A20250129829", "76", 3⟩, ⟨"§ 16, stk. 1", "A20250129829", "76", 3⟩, ⟨"§ 19", "A20250129829", "76", 3⟩, ⟨"§ 19", "A20250129829", "16", 1⟩, ⟨"§ 19", "A20250129829", "17", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 13, stk. 1", "A20250129829 § 76, stk. 3", "stk_out_of_range"⟩, ⟨"§ 15, stk. 1", "A20250129829 § 76, stk. 3", "stk_out_of_range"⟩, ⟨"§ 15, stk. 3", "A20250129829 § 76, stk. 3", "stk_out_of_range"⟩, ⟨"§ 16, stk. 1", "A20250129829 § 76, stk. 3", "stk_out_of_range"⟩, ⟨"§ 19", "A20250129829 § 76, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20090136705
