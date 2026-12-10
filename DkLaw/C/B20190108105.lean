import DkLaw.Basic
import DkLaw.D.A20240104529

namespace DkLaw.C.B20190108105
open DkLaw

def extRefs_A20240104529_0 : List ExtParaRef := [⟨"§ 1", "A20240104529", "19 a", 1⟩, ⟨"§ 3, stk. 1", "A20240104529", "19 a", 1⟩, ⟨"§ 3, stk. 1", "A20240104529", "19 a", 2⟩, ⟨"§ 3, stk. 1", "A20240104529", "19 a", 6⟩, ⟨"§ 3, stk. 2", "A20240104529", "4", 2⟩, ⟨"§ 3, stk. 2", "A20240104529", "19 a", 0⟩, ⟨"§ 7, stk. 2", "A20240104529", "19 a", 5⟩, ⟨"§ 8, stk. 1", "A20240104529", "19 a", 2⟩, ⟨"§ 8, stk. 2", "A20240104529", "19 a", 1⟩, ⟨"§ 8, stk. 2", "A20240104529", "19 a", 3⟩, ⟨"§ 9, stk. 1", "A20240104529", "19 a", 6⟩, ⟨"§ 10, stk. 1", "A20240104529", "19 a", 7⟩, ⟨"Indledning (hjemmel)", "A20240104529", "19 a", 8⟩]
def expectedExtFaults_A20240104529_0 : List ParaFault := []
theorem ext_verified_A20240104529_0 : checkExtParaRefsTo DkLaw.D.A20240104529.law extRefs_A20240104529_0 = expectedExtFaults_A20240104529_0 := by decide +kernel

end DkLaw.C.B20190108105
