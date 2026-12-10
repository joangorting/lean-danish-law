import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20260059205
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 3", "A20260054429", "6", 1⟩, ⟨"§ 5, stk. 1", "A20260054429", "31", 2⟩, ⟨"§ 5, stk. 1", "A20260054429", "72 b", 0⟩, ⟨"§ 5, stk. 1", "A20260054429", "72 d", 0⟩, ⟨"§ 7, stk. 2", "A20260054429", "72 b", 1⟩, ⟨"§ 10, stk. 1", "A20260054429", "6 b", 1⟩, ⟨"§ 24, stk. 3", "A20260054429", "89", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "28", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "69", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 2⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20260059205
