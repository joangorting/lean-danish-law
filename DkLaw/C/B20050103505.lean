import DkLaw.Basic
import DkLaw.D.A20250122829

namespace DkLaw.C.B20050103505
open DkLaw

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250122829", "3", 1⟩, ⟨"§ 3, stk. 1", "A20250122829", "2", 2⟩, ⟨"§ 3, stk. 1", "A20250122829", "2", 3⟩, ⟨"§ 3, stk. 1", "A20250122829", "21", 4⟩, ⟨"§ 3, stk. 1", "A20250122829", "33", 3⟩, ⟨"§ 5, stk. 1", "A20250122829", "21", 4⟩, ⟨"§ 5, stk. 1", "A20250122829", "2", 2⟩, ⟨"§ 5, stk. 1", "A20250122829", "19", 1⟩, ⟨"§ 5, stk. 1", "A20250122829", "2", 3⟩, ⟨"§ 5, stk. 1", "A20250122829", "33", 3⟩, ⟨"§ 6, stk. 2", "A20250122829", "19", 3⟩, ⟨"§ 6, stk. 3", "A20250122829", "2", 3⟩, ⟨"§ 7", "A20250122829", "4", 1⟩, ⟨"§ 14, stk. 1", "A20250122829", "17", 0⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.B20050103505
