import DkLaw.Basic
import DkLaw.D.A20240092329

namespace DkLaw.C.B20250047105
open DkLaw

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 2", "A20240092329", "7", 1⟩, ⟨"§ 2", "A20240092329", "16", 0⟩, ⟨"§ 3, stk. 1", "A20240092329", "14", 1⟩, ⟨"§ 3, stk. 2", "A20240092329", "23", 1⟩, ⟨"Indledning (hjemmel)", "A20240092329", "14", 3⟩, ⟨"Indledning (hjemmel)", "A20240092329", "18", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

end DkLaw.C.B20250047105
