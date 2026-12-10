import DkLaw.Basic
import DkLaw.D.A20260079429

namespace DkLaw.C.B20210112905
open DkLaw

def extRefs_A20260079429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079429", "3", 1⟩, ⟨"§ 2, stk. 1", "A20260079429", "3", 1⟩, ⟨"§ 5, stk. 3", "A20260079429", "54", 1⟩, ⟨"§ 5, stk. 4", "A20260079429", "54", 2⟩, ⟨"§ 13, stk. 2", "A20260079429", "3", 1⟩, ⟨"§ 28, stk. 1", "A20260079429", "64", 0⟩, ⟨"§ 34", "A20260079429", "54", 2⟩, ⟨"§ 58", "A20260079429", "67", 0⟩, ⟨"§ 59, stk. 2", "A20260079429", "71", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "4 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "18", 7⟩, ⟨"Indledning (hjemmel)", "A20260079429", "22", 2⟩, ⟨"Indledning (hjemmel)", "A20260079429", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "55", 1⟩, ⟨"Indledning (hjemmel)", "A20260079429", "57", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "61", 4⟩, ⟨"Indledning (hjemmel)", "A20260079429", "72", 1⟩]
def expectedExtFaults_A20260079429_0 : List ParaFault := []
theorem ext_verified_A20260079429_0 : checkExtParaRefsTo DkLaw.D.A20260079429.law extRefs_A20260079429_0 = expectedExtFaults_A20260079429_0 := by decide +kernel

end DkLaw.C.B20210112905
