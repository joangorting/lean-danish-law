import DkLaw.Basic
import DkLaw.D.A20260046329

namespace DkLaw.C.B20250151805
open DkLaw

def extRefs_A20260046329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260046329", "123", 4⟩, ⟨"§ 1, stk. 1", "A20260046329", "123", 5⟩, ⟨"§ 1, stk. 2", "A20260046329", "7", 0⟩, ⟨"§ 3, stk. 1", "A20260046329", "7", 0⟩, ⟨"§ 13, stk. 3", "A20260046329", "145", 0⟩, ⟨"§ 13, stk. 3", "A20260046329", "146", 0⟩, ⟨"Indledning (hjemmel)", "A20260046329", "123", 4⟩, ⟨"Indledning (hjemmel)", "A20260046329", "123", 5⟩]
def expectedExtFaults_A20260046329_0 : List ParaFault := []
theorem ext_verified_A20260046329_0 : checkExtParaRefsTo DkLaw.D.A20260046329.law extRefs_A20260046329_0 = expectedExtFaults_A20260046329_0 := by decide +kernel

end DkLaw.C.B20250151805
