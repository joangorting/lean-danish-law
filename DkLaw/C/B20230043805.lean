import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20230043805
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 2", "A20260054429", "5", 0⟩, ⟨"§ 2", "A20260054429", "20", 1⟩, ⟨"§ 4, stk. 1", "A20260054429", "2", 0⟩, ⟨"§ 5, stk. 1", "A20260054429", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "23 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "90", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20230043805
