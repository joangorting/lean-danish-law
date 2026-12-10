import DkLaw.Basic
import DkLaw.D.A20250150029

namespace DkLaw.C.B20260100905
open DkLaw

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250150029", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20250150029", "16", 3⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20260100905
