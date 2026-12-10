import DkLaw.Basic
import DkLaw.D.A20250150029

namespace DkLaw.C.B20240118505
open DkLaw

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250150029", "9", 4⟩, ⟨"§ 1, stk. 2", "A20250150029", "9 b", 0⟩, ⟨"§ 2, stk. 1", "A20250150029", "9 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250150029", "7 m", 1⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20240118505
