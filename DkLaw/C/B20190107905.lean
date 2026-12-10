import DkLaw.Basic
import DkLaw.D.A20240100829
import DkLaw.D.A20240104529

namespace DkLaw.C.B20190107905
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20240100829", "21", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20240104529_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240104529", "5", 0⟩, ⟨"§ 1, stk. 2", "A20240104529", "10 a", 0⟩, ⟨"§ 1, stk. 2", "A20240104529", "12", 0⟩, ⟨"§ 1, stk. 2", "A20240104529", "13", 0⟩, ⟨"§ 1, stk. 2", "A20240104529", "14", 0⟩, ⟨"§ 1, stk. 2", "A20240104529", "17 a", 0⟩, ⟨"§ 1, stk. 2", "A20240104529", "18 a", 0⟩, ⟨"§ 1, stk. 2", "A20240104529", "18 c", 0⟩, ⟨"§ 1, stk. 2", "A20240104529", "18 d", 2⟩, ⟨"§ 1, stk. 2", "A20240104529", "18", 0⟩, ⟨"§ 5", "A20240104529", "21", 4⟩, ⟨"§ 5", "A20240104529", "21", 5⟩, ⟨"§ 5", "A20240104529", "21", 6⟩, ⟨"§ 5", "A20240104529", "21", 7⟩, ⟨"§ 10", "A20240104529", "18 a", 1⟩, ⟨"§ 10", "A20240104529", "18 a", 2⟩, ⟨"§ 10", "A20240104529", "18 a", 3⟩, ⟨"§ 12", "A20240104529", "18 d", 0⟩, ⟨"§ 13", "A20240104529", "18 f", 0⟩, ⟨"§ 16", "A20240104529", "18 b", 1⟩, ⟨"§ 17", "A20240104529", "13 a", 0⟩, ⟨"§ 18", "A20240104529", "13 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240104529", "13 b", 2⟩, ⟨"Indledning (hjemmel)", "A20240104529", "20", 2⟩]
def expectedExtFaults_A20240104529_0 : List ParaFault := []
theorem ext_verified_A20240104529_0 : checkExtParaRefsTo DkLaw.D.A20240104529.law extRefs_A20240104529_0 = expectedExtFaults_A20240104529_0 := by decide +kernel

end DkLaw.C.B20190107905
