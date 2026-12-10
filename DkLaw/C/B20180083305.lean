import DkLaw.Basic
import DkLaw.D.A20260079429

namespace DkLaw.C.B20180083305
open DkLaw

def extRefs_A20260079429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079429", "3", 1⟩, ⟨"§ 1, stk. 2", "A20260079429", "3", 1⟩, ⟨"§ 2, stk. 1", "A20260079429", "48 a", 0⟩, ⟨"§ 2, stk. 1", "A20260079429", "45", 0⟩, ⟨"§ 2, stk. 1", "A20260079429", "3", 1⟩, ⟨"§ 3, stk. 1", "A20260079429", "3", 1⟩, ⟨"§ 3, stk. 1", "A20260079429", "45", 0⟩, ⟨"§ 3, stk. 3", "A20260079429", "28 a", 0⟩, ⟨"§ 6, stk. 1", "A20260079429", "45 b", 0⟩, ⟨"§ 26, stk. 2", "A20260079429", "5", 0⟩, ⟨"§ 26, stk. 2", "A20260079429", "9", 0⟩, ⟨"§ 31, stk. 1", "A20260079429", "28 a", 0⟩, ⟨"§ 45, stk. 2", "A20260079429", "71", 0⟩, ⟨"§ 45, stk. 3", "A20260079429", "71", 3⟩, ⟨"Indledning (hjemmel)", "A20260079429", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "43 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "44", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "45 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "45 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260079429", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "50", 4⟩, ⟨"Indledning (hjemmel)", "A20260079429", "50 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "72", 1⟩]
def expectedExtFaults_A20260079429_0 : List ParaFault := []
theorem ext_verified_A20260079429_0 : checkExtParaRefsTo DkLaw.D.A20260079429.law extRefs_A20260079429_0 = expectedExtFaults_A20260079429_0 := by decide +kernel

end DkLaw.C.B20180083305
