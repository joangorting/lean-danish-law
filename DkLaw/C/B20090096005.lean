import DkLaw.Basic
import DkLaw.D.A20240104529

namespace DkLaw.C.B20090096005
open DkLaw

def extRefs_A20240104529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240104529", "10", 0⟩, ⟨"§ 1, stk. 3", "A20240104529", "4", 0⟩, ⟨"§ 9, stk. 1", "A20240104529", "5", 0⟩, ⟨"§ 13, stk. 1", "A20240104529", "14", 2⟩, ⟨"§ 18, stk. 2", "A20240104529", "4", 0⟩, ⟨"§ 28, stk. 4", "A20240104529", "35", 0⟩, ⟨"§ 30, stk. 4", "A20240104529", "4", 0⟩, ⟨"§ 31, stk. 2", "A20240104529", "5", 0⟩, ⟨"§ 31, stk. 2", "A20240104529", "10 a", 0⟩, ⟨"§ 31, stk. 2", "A20240104529", "12", 0⟩, ⟨"§ 31, stk. 2", "A20240104529", "13", 0⟩, ⟨"§ 31, stk. 2", "A20240104529", "14", 0⟩, ⟨"§ 31, stk. 2", "A20240104529", "17 a", 0⟩, ⟨"§ 31, stk. 2", "A20240104529", "18 a", 0⟩, ⟨"§ 31, stk. 2", "A20240104529", "18 c", 2⟩, ⟨"§ 31, stk. 2", "A20240104529", "18", 0⟩, ⟨"§ 31, stk. 2", "A20240104529", "18 e", 0⟩, ⟨"§ 43", "A20240104529", "13 a", 0⟩, ⟨"§ 44", "A20240104529", "13 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240104529", "12", 5⟩, ⟨"Indledning (hjemmel)", "A20240104529", "13", 3⟩, ⟨"Indledning (hjemmel)", "A20240104529", "13 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240104529", "13 b", 2⟩, ⟨"Indledning (hjemmel)", "A20240104529", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20240104529", "20", 2⟩]
def expectedExtFaults_A20240104529_0 : List ParaFault := []
theorem ext_verified_A20240104529_0 : checkExtParaRefsTo DkLaw.D.A20240104529.law extRefs_A20240104529_0 = expectedExtFaults_A20240104529_0 := by decide +kernel

end DkLaw.C.B20090096005
