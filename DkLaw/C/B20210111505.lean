import DkLaw.Basic
import DkLaw.D.A20260098429

namespace DkLaw.C.B20210111505
open DkLaw

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098429", "31 a", 0⟩, ⟨"§ 2, stk. 2", "A20260098429", "31", 0⟩, ⟨"Indledning (hjemmel)", "A20260098429", "31 e", 5⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.B20210111505
