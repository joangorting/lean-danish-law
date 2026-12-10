import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20150066805
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1", "A20260054429", "72 e", 3⟩, ⟨"§ 1", "A20260054429", "72 a", 6⟩, ⟨"§ 1", "A20260054429", "72 d", 4⟩, ⟨"§ 1", "A20260054429", "72 d", 5⟩, ⟨"§ 2, stk. 1", "A20260054429", "72 e", 1⟩, ⟨"§ 2, stk. 1", "A20260054429", "72 e", 9⟩, ⟨"§ 2, stk. 2", "A20260054429", "72 e", 1⟩, ⟨"§ 2, stk. 4", "A20260054429", "72 a", 6⟩, ⟨"§ 2, stk. 4", "A20260054429", "72 d", 4⟩, ⟨"§ 2, stk. 4", "A20260054429", "72 d", 5⟩, ⟨"§ 2, stk. 4", "A20260054429", "72 e", 1⟩, ⟨"§ 2, stk. 4", "A20260054429", "72 e", 9⟩, ⟨"§ 3, stk. 1", "A20260054429", "72 a", 6⟩, ⟨"§ 3, stk. 1", "A20260054429", "72 d", 4⟩, ⟨"§ 3, stk. 1", "A20260054429", "72 d", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "72 e", 10⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20150066805
