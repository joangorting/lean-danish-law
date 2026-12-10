import DkLaw.Basic
import DkLaw.D.A20250154329

namespace DkLaw.C.B20240155705
open DkLaw

def extRefs_A20250154329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250154329", "1", 2⟩, ⟨"§ 2", "A20250154329", "16", 0⟩, ⟨"§ 14, stk. 5", "A20250154329", "1", 2⟩, ⟨"§ 16, stk. 4", "A20250154329", "1", 2⟩, ⟨"§ 20, stk. 4", "A20250154329", "1", 2⟩, ⟨"§ 21, stk. 2", "A20250154329", "1", 2⟩, ⟨"§ 23, stk. 6", "A20250154329", "1", 2⟩, ⟨"§ 26", "A20250154329", "16", 0⟩, ⟨"§ 28", "A20250154329", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20250154329", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20250154329", "42", 7⟩]
def expectedExtFaults_A20250154329_0 : List ParaFault := []
theorem ext_verified_A20250154329_0 : checkExtParaRefsTo DkLaw.D.A20250154329.law extRefs_A20250154329_0 = expectedExtFaults_A20250154329_0 := by decide +kernel

end DkLaw.C.B20240155705
