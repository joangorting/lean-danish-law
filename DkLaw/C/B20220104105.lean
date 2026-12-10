import DkLaw.Basic
import DkLaw.D.A20250122829

namespace DkLaw.C.B20220104105
open DkLaw

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 1", "A20250122829", "5", 1⟩, ⟨"§ 2, stk. 1", "A20250122829", "8", 3⟩, ⟨"§ 8, stk. 1", "A20250122829", "10", 3⟩, ⟨"§ 14, stk. 3", "A20250122829", "36", 1⟩, ⟨"§ 15, stk. 1", "A20250122829", "35 a", 5⟩, ⟨"§ 15, stk. 2", "A20250122829", "48", 1⟩, ⟨"§ 15, stk. 2", "A20250122829", "48", 2⟩, ⟨"Indledning (hjemmel)", "A20250122829", "10", 5⟩, ⟨"Indledning (hjemmel)", "A20250122829", "10", 6⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.B20220104105
