import DkLaw.Basic
import DkLaw.D.A20260043329

namespace DkLaw.C.B20230111405
open DkLaw

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260043329", "11", 1⟩, ⟨"§ 3, stk. 2", "A20260043329", "2", 1⟩, ⟨"§ 3, stk. 3", "A20260043329", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20260043329", "30 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260043329", "78", 6⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

end DkLaw.C.B20230111405
