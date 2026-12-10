import DkLaw.Basic
import DkLaw.D.A20260079429

namespace DkLaw.C.B20170140705
open DkLaw

def extRefs_A20260079429_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260079429", "28", 0⟩, ⟨"§ 1, stk. 2", "A20260079429", "3", 1⟩, ⟨"§ 2, stk. 1", "A20260079429", "3", 1⟩, ⟨"§ 3", "A20260079429", "3", 1⟩, ⟨"§ 5, stk. 1", "A20260079429", "42", 1⟩, ⟨"§ 5, stk. 2", "A20260079429", "42", 2⟩, ⟨"§ 5, stk. 3", "A20260079429", "33", 0⟩, ⟨"§ 5, stk. 3", "A20260079429", "34", 0⟩, ⟨"§ 90, stk. 1", "A20260079429", "38", 1⟩, ⟨"§ 107, stk. 6", "A20260079429", "38", 3⟩, ⟨"§ 134, stk. 4", "A20260079429", "34", 0⟩, ⟨"§ 137", "A20260079429", "38", 0⟩, ⟨"§ 160, stk. 2", "A20260079429", "71", 0⟩, ⟨"§ 160, stk. 3", "A20260079429", "71", 3⟩, ⟨"§ 161, stk. 5", "A20260079429", "29", 0⟩, ⟨"§ 161, stk. 5", "A20260079429", "29 a", 0⟩, ⟨"§ 161, stk. 6", "A20260079429", "28", 0⟩, ⟨"§ 161, stk. 6", "A20260079429", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "4 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "18", 7⟩, ⟨"Indledning (hjemmel)", "A20260079429", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "44", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "61", 4⟩, ⟨"Indledning (hjemmel)", "A20260079429", "72", 1⟩]
def expectedExtFaults_A20260079429_0 : List ParaFault := []
theorem ext_verified_A20260079429_0 : checkExtParaRefsTo DkLaw.D.A20260079429.law extRefs_A20260079429_0 = expectedExtFaults_A20260079429_0 := by decide +kernel

end DkLaw.C.B20170140705
