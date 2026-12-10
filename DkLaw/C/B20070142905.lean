import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20070142905
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 5", "A20250129829", "143", 0⟩, ⟨"§ 6, stk. 2", "A20250129829", "15 b", 0⟩, ⟨"§ 6, stk. 3", "A20250129829", "147 c", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "130", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 6, stk. 2", "A20250129829 § 15 b", "missing_para"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20070142905
