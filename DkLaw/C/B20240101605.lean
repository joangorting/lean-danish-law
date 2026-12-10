import DkLaw.Basic
import DkLaw.D.A20250154329

namespace DkLaw.C.B20240101605
open DkLaw

def extRefs_A20250154329_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20250154329", "3", 0⟩, ⟨"§ 5, stk. 2", "A20250154329", "4", 0⟩, ⟨"§ 7, stk. 1", "A20250154329", "16", 1⟩, ⟨"§ 17, stk. 2", "A20250154329", "3", 0⟩, ⟨"§ 17, stk. 2", "A20250154329", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20250154329", "3", 6⟩, ⟨"Indledning (hjemmel)", "A20250154329", "42", 7⟩]
def expectedExtFaults_A20250154329_0 : List ParaFault := []
theorem ext_verified_A20250154329_0 : checkExtParaRefsTo DkLaw.D.A20250154329.law extRefs_A20250154329_0 = expectedExtFaults_A20250154329_0 := by decide +kernel

end DkLaw.C.B20240101605
