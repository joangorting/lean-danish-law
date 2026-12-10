import DkLaw.Basic
import DkLaw.D.A20260064429

namespace DkLaw.C.B20240069805
open DkLaw

def extRefs_A20260064429_0 : List ExtParaRef := [⟨"§ 1", "A20260064429", "52", 5⟩, ⟨"§ 1", "A20260064429", "5", 0⟩, ⟨"§ 1", "A20260064429", "15", 0⟩, ⟨"§ 1", "A20260064429", "47", 0⟩, ⟨"§ 1", "A20260064429", "14", 0⟩, ⟨"§ 6, stk. 1", "A20260064429", "15", 0⟩, ⟨"§ 6, stk. 5", "A20260064429", "31", 4⟩, ⟨"§ 6, stk. 5", "A20260064429", "14", 3⟩, ⟨"§ 7, stk. 1", "A20260064429", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20260064429", "14", 6⟩, ⟨"Indledning (hjemmel)", "A20260064429", "14", 7⟩]
def expectedExtFaults_A20260064429_0 : List ParaFault := []
theorem ext_verified_A20260064429_0 : checkExtParaRefsTo DkLaw.D.A20260064429.law extRefs_A20260064429_0 = expectedExtFaults_A20260064429_0 := by decide +kernel

end DkLaw.C.B20240069805
