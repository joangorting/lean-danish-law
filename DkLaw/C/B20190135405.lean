import DkLaw.Basic
import DkLaw.D.A20260079429

namespace DkLaw.C.B20190135405
open DkLaw

def extRefs_A20260079429_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260079429", "61", 4⟩, ⟨"§ 2, stk. 3", "A20260079429", "61", 5⟩, ⟨"§ 4", "A20260079429", "62", 1⟩, ⟨"Indledning (hjemmel)", "A20260079429", "4 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "52", 2⟩, ⟨"Indledning (hjemmel)", "A20260079429", "61", 3⟩, ⟨"Indledning (hjemmel)", "A20260079429", "61", 8⟩]
def expectedExtFaults_A20260079429_0 : List ParaFault := []
theorem ext_verified_A20260079429_0 : checkExtParaRefsTo DkLaw.D.A20260079429.law extRefs_A20260079429_0 = expectedExtFaults_A20260079429_0 := by decide +kernel

end DkLaw.C.B20190135405
