import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20080117905
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250129829", "743", 1⟩, ⟨"§ 2, stk. 1", "A20250129829", "743", 2⟩, ⟨"§ 2, stk. 1", "A20250129829", "743", 3⟩, ⟨"Indledning (hjemmel)", "A20250129829", "743", 4⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 2, stk. 1", "A20250129829 § 743, stk. 2", "stk_out_of_range"⟩, ⟨"§ 2, stk. 1", "A20250129829 § 743, stk. 3", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20250129829 § 743, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20080117905
