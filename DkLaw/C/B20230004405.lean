import DkLaw.Basic
import DkLaw.D.A20260046329

namespace DkLaw.C.B20230004405
open DkLaw

def extRefs_A20260046329_0 : List ExtParaRef := [⟨"§ 1", "A20260046329", "9", 0⟩, ⟨"§ 1", "A20260046329", "60", 1⟩, ⟨"§ 3, stk. 1", "A20260046329", "99", 0⟩, ⟨"§ 3, stk. 1", "A20260046329", "104", 0⟩, ⟨"§ 3, stk. 1", "A20260046329", "106", 0⟩, ⟨"§ 4, stk. 4", "A20260046329", "18", 1⟩, ⟨"§ 4, stk. 4", "A20260046329", "18", 3⟩, ⟨"§ 4, stk. 5", "A20260046329", "18", 3⟩, ⟨"§ 4, stk. 5", "A20260046329", "10", 3⟩, ⟨"Indledning (hjemmel)", "A20260046329", "10", 4⟩, ⟨"Indledning (hjemmel)", "A20260046329", "60", 8⟩, ⟨"Indledning (hjemmel)", "A20260046329", "152", 7⟩]
def expectedExtFaults_A20260046329_0 : List ParaFault := []
theorem ext_verified_A20260046329_0 : checkExtParaRefsTo DkLaw.D.A20260046329.law extRefs_A20260046329_0 = expectedExtFaults_A20260046329_0 := by decide +kernel

end DkLaw.C.B20230004405
