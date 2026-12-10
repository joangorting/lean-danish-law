import DkLaw.Basic
import DkLaw.D.A20260043329

namespace DkLaw.C.B20240114305
open DkLaw

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 1", "A20260043329", "1", 1⟩, ⟨"§ 2", "A20260043329", "2", 0⟩, ⟨"§ 2", "A20260043329", "17", 1⟩, ⟨"Indledning (hjemmel)", "A20260043329", "17 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260043329", "78", 6⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

end DkLaw.C.B20240114305
