import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20070109605
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260054429", "65", 1⟩, ⟨"§ 2, stk. 1", "A20260054429", "65 a", 2⟩, ⟨"§ 5, stk. 2", "A20260054429", "65 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20070109605
