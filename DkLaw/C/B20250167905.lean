import DkLaw.Basic
import DkLaw.D.A20250043330

namespace DkLaw.C.B20250167905
open DkLaw

def extRefs_A20250043330_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20250043330", "4", 2⟩, ⟨"§ 13, stk. 1", "A20250043330", "7", 0⟩, ⟨"§ 13, stk. 1", "A20250043330", "8", 0⟩, ⟨"§ 14, stk. 2", "A20250043330", "2", 0⟩, ⟨"§ 16, stk. 1", "A20250043330", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20250043330", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20250043330", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20250043330", "13", 2⟩]
def expectedExtFaults_A20250043330_0 : List ParaFault := []
theorem ext_verified_A20250043330_0 : checkExtParaRefsTo DkLaw.D.A20250043330.law extRefs_A20250043330_0 = expectedExtFaults_A20250043330_0 := by decide +kernel

end DkLaw.C.B20250167905
