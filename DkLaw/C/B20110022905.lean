import DkLaw.Basic
import DkLaw.D.A20250122829

namespace DkLaw.C.B20110022905
open DkLaw

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250122829", "3", 0⟩, ⟨"§ 2, stk. 2", "A20250122829", "9", 0⟩, ⟨"§ 5", "A20250122829", "10", 2⟩, ⟨"§ 5", "A20250122829", "9", 0⟩, ⟨"§ 6, stk. 1", "A20250122829", "9", 1⟩, ⟨"§ 6, stk. 2", "A20250122829", "9", 0⟩, ⟨"§ 6, stk. 4", "A20250122829", "9", 0⟩, ⟨"§ 7", "A20250122829", "12", 0⟩, ⟨"§ 9, stk. 1", "A20250122829", "9", 0⟩, ⟨"§ 10, stk. 1", "A20250122829", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 0⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.B20110022905
