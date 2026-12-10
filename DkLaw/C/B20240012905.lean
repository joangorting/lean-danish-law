import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20240012905
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129829", "62 h", 1⟩, ⟨"§ 2, stk. 1", "A20250129829", "61 h", 3⟩, ⟨"§ 3", "A20250129829", "62 i", 1⟩, ⟨"§ 3", "A20250129829", "62 i", 8⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20250129829 § 62 h", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20250129829 § 61 h", "missing_para"⟩, ⟨"§ 3", "A20250129829 § 62 i", "missing_para"⟩, ⟨"§ 3", "A20250129829 § 62 i", "missing_para"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20240012905
