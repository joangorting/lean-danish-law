import DkLaw.Basic
import DkLaw.D.A20250108929

namespace DkLaw.C.B20250172005
open DkLaw

def extRefs_A20250108929_0 : List ExtParaRef := [⟨"§ 1", "A20250108929", "53", 1⟩, ⟨"§ 1", "A20250108929", "53", 3⟩, ⟨"§ 2", "A20250108929", "53", 5⟩, ⟨"§ 3, stk. 1", "A20250108929", "53", 3⟩, ⟨"§ 3, stk. 1", "A20250108929", "53", 4⟩, ⟨"§ 3, stk. 1", "A20250108929", "53", 5⟩, ⟨"§ 3, stk. 1", "A20250108929", "68", 1⟩, ⟨"§ 3, stk. 1", "A20250108929", "53", 1⟩, ⟨"§ 3, stk. 2", "A20250108929", "53", 2⟩, ⟨"§ 4", "A20250108929", "53", 4⟩, ⟨"Indledning (hjemmel)", "A20250108929", "53", 5⟩, ⟨"Indledning (hjemmel)", "A20250108929", "62", 2⟩]
def expectedExtFaults_A20250108929_0 : List ParaFault := []
theorem ext_verified_A20250108929_0 : checkExtParaRefsTo DkLaw.D.A20250108929.law extRefs_A20250108929_0 = expectedExtFaults_A20250108929_0 := by decide +kernel

end DkLaw.C.B20250172005
