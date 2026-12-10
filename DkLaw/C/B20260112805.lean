import DkLaw.Basic
import DkLaw.D.A20260043329

namespace DkLaw.C.B20260112805
open DkLaw

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260043329", "2", 0⟩, ⟨"§ 18, stk. 1", "A20260043329", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20260043329", "18", 9⟩, ⟨"Indledning (hjemmel)", "A20260043329", "80", 6⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

end DkLaw.C.B20260112805
