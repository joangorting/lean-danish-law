import DkLaw.Basic
import DkLaw.D.A20260062429

namespace DkLaw.C.B20210071405
open DkLaw

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260062429", "54", 1⟩, ⟨"§ 1, stk. 2", "A20260062429", "54", 1⟩, ⟨"§ 2, stk. 1", "A20260062429", "54", 1⟩, ⟨"§ 2, stk. 1", "A20260062429", "65", 0⟩, ⟨"§ 3, stk. 1", "A20260062429", "54", 1⟩, ⟨"§ 3, stk. 2", "A20260062429", "54", 1⟩, ⟨"Indledning (hjemmel)", "A20260062429", "54", 2⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := []
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

end DkLaw.C.B20210071405
