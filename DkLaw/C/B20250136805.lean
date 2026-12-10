import DkLaw.Basic
import DkLaw.D.A20250024529

namespace DkLaw.C.B20250136805
open DkLaw

def extRefs_A20250024529_0 : List ExtParaRef := [⟨"§ 2", "A20250024529", "16 a", 1⟩, ⟨"§ 9, stk. 2", "A20250024529", "19 c", 0⟩, ⟨"§ 9, stk. 2", "A20250024529", "19 d", 4⟩, ⟨"§ 9, stk. 2", "A20250024529", "19 d", 1⟩, ⟨"Indledning (hjemmel)", "A20250024529", "18", 5⟩, ⟨"Indledning (hjemmel)", "A20250024529", "18 c", 3⟩, ⟨"Indledning (hjemmel)", "A20250024529", "19", 3⟩, ⟨"Indledning (hjemmel)", "A20250024529", "19", 7⟩, ⟨"Indledning (hjemmel)", "A20250024529", "20", 3⟩]
def expectedExtFaults_A20250024529_0 : List ParaFault := []
theorem ext_verified_A20250024529_0 : checkExtParaRefsTo DkLaw.D.A20250024529.law extRefs_A20250024529_0 = expectedExtFaults_A20250024529_0 := by decide +kernel

end DkLaw.C.B20250136805
