import DkLaw.Basic
import DkLaw.D.A20250108029

namespace DkLaw.C.B20170123305
open DkLaw

def extRefs_A20250108029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250108029", "3", 0⟩, ⟨"§ 1, stk. 1", "A20250108029", "4", 1⟩, ⟨"§ 1, stk. 1", "A20250108029", "6", 2⟩, ⟨"§ 1, stk. 1", "A20250108029", "8", 0⟩, ⟨"§ 1, stk. 1", "A20250108029", "13", 1⟩, ⟨"§ 1, stk. 1", "A20250108029", "14 a", 0⟩, ⟨"§ 2", "A20250108029", "16", 1⟩, ⟨"§ 2", "A20250108029", "3", 0⟩, ⟨"§ 2", "A20250108029", "4", 1⟩, ⟨"§ 2", "A20250108029", "6", 2⟩, ⟨"§ 2", "A20250108029", "8", 0⟩, ⟨"§ 2", "A20250108029", "13", 1⟩, ⟨"§ 2", "A20250108029", "14 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250108029", "15", 1⟩, ⟨"Indledning (hjemmel)", "A20250108029", "15", 2⟩]
def expectedExtFaults_A20250108029_0 : List ParaFault := []
theorem ext_verified_A20250108029_0 : checkExtParaRefsTo DkLaw.D.A20250108029.law extRefs_A20250108029_0 = expectedExtFaults_A20250108029_0 := by decide +kernel

end DkLaw.C.B20170123305
