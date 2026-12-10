import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20070143105
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20250129829", "133", 0⟩, ⟨"§ 4, stk. 2", "A20250129829", "134", 0⟩, ⟨"§ 5", "A20250129829", "143", 0⟩, ⟨"§ 13, stk. 2", "A20250129829", "124", 0⟩, ⟨"§ 13, stk. 2", "A20250129829", "127", 0⟩, ⟨"§ 13, stk. 2", "A20250129829", "124", 5⟩, ⟨"§ 13, stk. 2", "A20250129829", "124", 8⟩, ⟨"§ 15, stk. 3", "A20250129829", "124", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "130", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 13, stk. 2", "A20250129829 § 124, stk. 5", "stk_out_of_range"⟩, ⟨"§ 13, stk. 2", "A20250129829 § 124, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20070143105
