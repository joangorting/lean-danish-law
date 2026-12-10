import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20100163105
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129829", "729 c", 1⟩, ⟨"§ 1, stk. 1", "A20250129829", "729 c", 2⟩, ⟨"§ 1, stk. 1", "A20250129829", "729 c", 3⟩, ⟨"§ 1, stk. 1", "A20250129829", "729 c", 4⟩, ⟨"§ 1, stk. 1", "A20250129829", "729 c", 5⟩, ⟨"Indledning (hjemmel)", "A20250129829", "729 c", 6⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20100163105
