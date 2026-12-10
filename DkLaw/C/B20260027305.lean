import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20260027305
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1", "A20250129829", "765", 1⟩, ⟨"§ 1", "A20250129829", "765", 3⟩, ⟨"Indledning (hjemmel)", "A20250129829", "765", 8⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250129829 § 765, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20260027305
