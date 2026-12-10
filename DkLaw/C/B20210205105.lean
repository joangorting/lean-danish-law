import DkLaw.Basic
import DkLaw.D.A20250122829

namespace DkLaw.C.B20210205105
open DkLaw

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250122829", "54", 1⟩, ⟨"§ 2, stk. 1", "A20250122829", "56", 0⟩, ⟨"§ 2, stk. 1", "A20250122829", "35 b", 4⟩, ⟨"§ 2, stk. 1", "A20250122829", "48", 2⟩, ⟨"§ 2, stk. 1", "A20250122829", "35 a", 5⟩, ⟨"§ 2, stk. 1", "A20250122829", "48", 1⟩, ⟨"§ 3, stk. 1", "A20250122829", "55", 1⟩, ⟨"§ 3, stk. 1", "A20250122829", "35 b", 4⟩, ⟨"§ 3, stk. 1", "A20250122829", "52", 2⟩, ⟨"§ 3, stk. 1", "A20250122829", "55", 4⟩, ⟨"§ 3, stk. 1", "A20250122829", "48", 1⟩, ⟨"§ 3, stk. 1", "A20250122829", "48", 2⟩, ⟨"§ 4, stk. 1", "A20250122829", "47", 0⟩, ⟨"§ 4, stk. 1", "A20250122829", "52", 4⟩, ⟨"§ 4, stk. 1", "A20250122829", "52", 5⟩, ⟨"§ 8", "A20250122829", "54", 1⟩, ⟨"§ 11", "A20250122829", "52", 7⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 4⟩, ⟨"Indledning (hjemmel)", "A20250122829", "58", 0⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.B20210205105
