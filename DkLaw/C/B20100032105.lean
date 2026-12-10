import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20100032105
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 23, stk. 1", "A20250129829", "379", 2⟩, ⟨"§ 23, stk. 1", "A20250129829", "24", 0⟩, ⟨"§ 23, stk. 1", "A20250129829", "28", 0⟩, ⟨"§ 30, stk. 1", "A20250129829", "379", 1⟩, ⟨"§ 31", "A20250129829", "379", 1⟩, ⟨"§ 41", "A20250129829", "379", 1⟩, ⟨"§ 42, stk. 2", "A20250129829", "379", 1⟩, ⟨"§ 52", "A20250129829", "380", 0⟩, ⟨"§ 55, stk. 1", "A20250129829", "380", 0⟩, ⟨"§ 82", "A20250129829", "379", 1⟩, ⟨"§ 83", "A20250129829", "380", 0⟩, ⟨"§ 84", "A20250129829", "381", 1⟩, ⟨"§ 85", "A20250129829", "381", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 23, stk. 1", "A20250129829 § 379, stk. 2", "stk_out_of_range"⟩, ⟨"§ 85", "A20250129829 § 381, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20100032105
