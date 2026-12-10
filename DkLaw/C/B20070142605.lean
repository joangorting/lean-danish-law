import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20070142605
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1", "A20250129829", "124", 3⟩, ⟨"§ 1", "A20250129829", "124", 5⟩, ⟨"§ 9, stk. 2", "A20250129829", "147 c", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "124", 5⟩, ⟨"Indledning (hjemmel)", "A20250129829", "124", 8⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 1", "A20250129829 § 124, stk. 5", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20250129829 § 124, stk. 5", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20250129829 § 124, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20070142605
