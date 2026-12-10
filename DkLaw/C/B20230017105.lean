import DkLaw.Basic
import DkLaw.D.A20240104529

namespace DkLaw.C.B20230017105
open DkLaw

def extRefs_A20240104529_0 : List ExtParaRef := [⟨"§ 1", "A20240104529", "34", 0⟩, ⟨"§ 4, stk. 1", "A20240104529", "35", 0⟩, ⟨"§ 8, stk. 4", "A20240104529", "36", 3⟩, ⟨"§ 8, stk. 5", "A20240104529", "32", 3⟩, ⟨"§ 9, stk. 1", "A20240104529", "24", 2⟩, ⟨"§ 9, stk. 2", "A20240104529", "36", 2⟩, ⟨"§ 9, stk. 3", "A20240104529", "36", 2⟩, ⟨"§ 11, stk. 1", "A20240104529", "32", 3⟩, ⟨"§ 11, stk. 1", "A20240104529", "36", 3⟩, ⟨"§ 11, stk. 2", "A20240104529", "36", 3⟩, ⟨"§ 16, stk. 2", "A20240104529", "38", 1⟩, ⟨"Indledning (hjemmel)", "A20240104529", "36", 4⟩]
def expectedExtFaults_A20240104529_0 : List ParaFault := []
theorem ext_verified_A20240104529_0 : checkExtParaRefsTo DkLaw.D.A20240104529.law extRefs_A20240104529_0 = expectedExtFaults_A20240104529_0 := by decide +kernel

end DkLaw.C.B20230017105
