import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20220145205
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 2", "A20260054429", "5", 0⟩, ⟨"§ 4, stk. 3", "A20260054429", "5", 0⟩, ⟨"§ 8, stk. 1", "A20260054429", "85 d", 1⟩, ⟨"§ 8, stk. 2", "A20260054429", "89", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "82 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20220145205
