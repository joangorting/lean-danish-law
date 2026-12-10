import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20200203705
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250129829", "370", 0⟩, ⟨"§ 1, stk. 3", "A20250129829", "484", 0⟩, ⟨"§ 1, stk. 3", "A20250129829", "501", 1⟩, ⟨"§ 1, stk. 3", "A20250129829", "530", 1⟩, ⟨"§ 1, stk. 4", "A20250129829", "765", 1⟩, ⟨"§ 2, stk. 2", "A20250129829", "391", 1⟩, ⟨"§ 2, stk. 2", "A20250129829", "391", 2⟩, ⟨"§ 2, stk. 3", "A20250129829", "764", 0⟩, ⟨"§ 2, stk. 5", "A20250129829", "34", 0⟩, ⟨"§ 2, stk. 6", "A20250129829", "34", 0⟩, ⟨"§ 4, stk. 3", "A20250129829", "34", 0⟩, ⟨"§ 6", "A20250129829", "53", 2⟩, ⟨"§ 7, stk. 1", "A20250129829", "717", 3⟩, ⟨"§ 7, stk. 1", "A20250129829", "53", 2⟩, ⟨"§ 7, stk. 1", "A20250129829", "53", 5⟩, ⟨"§ 7, stk. 2", "A20250129829", "49", 0⟩, ⟨"§ 7, stk. 2", "A20250129829", "53", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 6", "A20250129829 § 53, stk. 2", "stk_out_of_range"⟩, ⟨"§ 7, stk. 1", "A20250129829 § 717", "repealed_para"⟩, ⟨"§ 7, stk. 1", "A20250129829 § 53, stk. 2", "stk_out_of_range"⟩, ⟨"§ 7, stk. 1", "A20250129829 § 53, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20200203705
