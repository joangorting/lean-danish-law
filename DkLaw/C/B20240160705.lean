import DkLaw.Basic
import DkLaw.D.A20250154329

namespace DkLaw.C.B20240160705
open DkLaw

def extRefs_A20250154329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250154329", "2", 1⟩, ⟨"§ 13, stk. 7", "A20250154329", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20250154329", "11", 3⟩, ⟨"Indledning (hjemmel)", "A20250154329", "42", 7⟩]
def expectedExtFaults_A20250154329_0 : List ParaFault := []
theorem ext_verified_A20250154329_0 : checkExtParaRefsTo DkLaw.D.A20250154329.law extRefs_A20250154329_0 = expectedExtFaults_A20250154329_0 := by decide +kernel

end DkLaw.C.B20240160705
