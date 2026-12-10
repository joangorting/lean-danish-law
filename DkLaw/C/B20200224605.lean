import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20200224605
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1", "A20260054429", "4", 1⟩, ⟨"§ 3, stk. 1", "A20260054429", "47", 5⟩, ⟨"§ 3, stk. 2", "A20260054429", "85", 2⟩, ⟨"§ 4", "A20260054429", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "47", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "85", 3⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20200224605
