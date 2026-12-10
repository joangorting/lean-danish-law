import DkLaw.Basic
import DkLaw.D.A20260044529

namespace DkLaw.C.B20220163105
open DkLaw

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260044529", "82", 0⟩, ⟨"§ 2, stk. 1", "A20260044529", "82", 2⟩, ⟨"§ 4, stk. 1", "A20260044529", "91", 0⟩, ⟨"§ 22", "A20260044529", "87", 1⟩, ⟨"§ 35, stk. 2", "A20260044529", "92", 0⟩, ⟨"§ 38", "A20260044529", "87", 3⟩, ⟨"§ 38", "A20260044529", "85", 3⟩, ⟨"§ 59, stk. 1", "A20260044529", "149", 0⟩, ⟨"§ 66, stk. 4", "A20260044529", "89", 0⟩, ⟨"§ 66 a, stk. 1", "A20260044529", "58", 1⟩, ⟨"§ 66 a, stk. 2", "A20260044529", "58", 0⟩, ⟨"§ 66 a, stk. 6", "A20260044529", "58", 2⟩, ⟨"§ 73, stk. 6", "A20260044529", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260044529", "87", 4⟩, ⟨"Indledning (hjemmel)", "A20260044529", "95", 0⟩, ⟨"Indledning (hjemmel)", "A20260044529", "190", 6⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

end DkLaw.C.B20220163105
