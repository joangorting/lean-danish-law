import DkLaw.Basic
import DkLaw.D.A20240104529

namespace DkLaw.C.B20090095705
open DkLaw

def extRefs_A20240104529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240104529", "6", 2⟩, ⟨"§ 1, stk. 2", "A20240104529", "3", 0⟩, ⟨"§ 1, stk. 2", "A20240104529", "31", 0⟩, ⟨"§ 4", "A20240104529", "21", 2⟩, ⟨"§ 5", "A20240104529", "5", 0⟩, ⟨"§ 5", "A20240104529", "11", 0⟩, ⟨"§ 7, stk. 2", "A20240104529", "14", 0⟩, ⟨"§ 7, stk. 2", "A20240104529", "17", 0⟩, ⟨"§ 9", "A20240104529", "32", 2⟩, ⟨"§ 9", "A20240104529", "32", 3⟩, ⟨"§ 10, stk. 2", "A20240104529", "32", 3⟩, ⟨"§ 11, stk. 1", "A20240104529", "35", 0⟩, ⟨"§ 11, stk. 2", "A20240104529", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20240104529", "33", 0⟩]
def expectedExtFaults_A20240104529_0 : List ParaFault := []
theorem ext_verified_A20240104529_0 : checkExtParaRefsTo DkLaw.D.A20240104529.law extRefs_A20240104529_0 = expectedExtFaults_A20240104529_0 := by decide +kernel

end DkLaw.C.B20090095705
