import DkLaw.Basic
import DkLaw.D.A20250174129

namespace DkLaw.C.B20210234105
open DkLaw

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 2, stk. 6", "A20250174129", "35", 3⟩, ⟨"§ 9, stk. 1", "A20250174129", "35", 3⟩, ⟨"§ 14, stk. 1", "A20250174129", "35", 3⟩, ⟨"§ 14, stk. 3", "A20250174129", "34", 2⟩, ⟨"§ 17, stk. 4", "A20250174129", "35", 3⟩, ⟨"Indledning (hjemmel)", "A20250174129", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20250174129", "36", 1⟩, ⟨"Indledning (hjemmel)", "A20250174129", "36", 2⟩, ⟨"Indledning (hjemmel)", "A20250174129", "36", 3⟩, ⟨"Indledning (hjemmel)", "A20250174129", "36 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250174129", "70", 4⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

end DkLaw.C.B20210234105
