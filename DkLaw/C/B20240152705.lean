import DkLaw.Basic
import DkLaw.D.A20250124329

namespace DkLaw.C.B20240152705
open DkLaw

def extRefs_A20250124329_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250124329", "2 a", 3⟩, ⟨"§ 5, stk. 1", "A20250124329", "2 a", 3⟩, ⟨"§ 5, stk. 2", "A20250124329", "2 a", 3⟩, ⟨"§ 6", "A20250124329", "2 b", 0⟩, ⟨"§ 9", "A20250124329", "2 a", 10⟩, ⟨"§ 14", "A20250124329", "2", 9⟩, ⟨"§ 15", "A20250124329", "2 a", 8⟩, ⟨"Indledning (hjemmel)", "A20250124329", "2", 9⟩, ⟨"Indledning (hjemmel)", "A20250124329", "2 a", 8⟩, ⟨"Indledning (hjemmel)", "A20250124329", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20250124329", "3", 5⟩, ⟨"Indledning (hjemmel)", "A20250124329", "3", 6⟩, ⟨"Indledning (hjemmel)", "A20250124329", "3", 7⟩]
def expectedExtFaults_A20250124329_0 : List ParaFault := []
theorem ext_verified_A20250124329_0 : checkExtParaRefsTo DkLaw.D.A20250124329.law extRefs_A20250124329_0 = expectedExtFaults_A20250124329_0 := by decide +kernel

end DkLaw.C.B20240152705
