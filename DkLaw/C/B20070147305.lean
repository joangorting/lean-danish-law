import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20070147305
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1", "A20250129829", "119", 2⟩, ⟨"§ 2", "A20250129829", "135 a", 0⟩, ⟨"§ 4, stk. 1", "A20250129829", "119", 5⟩, ⟨"§ 8, stk. 1", "A20250129829", "126", 3⟩, ⟨"§ 19, stk. 1", "A20250129829", "119", 2⟩, ⟨"§ 19, stk. 2", "A20250129829", "119", 2⟩, ⟨"§ 21, stk. 1", "A20250129829", "119", 6⟩, ⟨"Indledning (hjemmel)", "A20250129829", "119", 5⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 21, stk. 1", "A20250129829 § 119, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20070147305
