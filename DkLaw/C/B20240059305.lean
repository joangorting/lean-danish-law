import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20240059305
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 2", "A20260054429", "72 a", 5⟩, ⟨"§ 9, stk. 1", "A20260054429", "88", 0⟩, ⟨"§ 9, stk. 2", "A20260054429", "89", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "82 b", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "72 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "82 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20240059305
