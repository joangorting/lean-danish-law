import DkLaw.Basic
import DkLaw.D.A20250105929

namespace DkLaw.C.B20220125305
open DkLaw

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 56, stk. 1", "A20250105929", "58", 0⟩, ⟨"§ 57", "A20250105929", "60", 0⟩, ⟨"§ 57", "A20250105929", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20250105929", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20250105929", "48", 2⟩, ⟨"Indledning (hjemmel)", "A20250105929", "48", 3⟩, ⟨"Indledning (hjemmel)", "A20250105929", "52", 3⟩, ⟨"Indledning (hjemmel)", "A20250105929", "59", 2⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

end DkLaw.C.B20220125305
