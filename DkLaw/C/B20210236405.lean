import DkLaw.Basic
import DkLaw.D.A20260043329

namespace DkLaw.C.B20210236405
open DkLaw

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 1", "A20260043329", "1", 1⟩, ⟨"§ 2, stk. 1", "A20260043329", "10", 0⟩, ⟨"§ 2, stk. 1", "A20260043329", "14", 0⟩, ⟨"§ 2, stk. 1", "A20260043329", "18", 0⟩, ⟨"§ 2, stk. 2", "A20260043329", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20260043329", "1", 6⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

end DkLaw.C.B20210236405
