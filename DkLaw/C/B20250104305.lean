import DkLaw.Basic
import DkLaw.D.A20260073029

namespace DkLaw.C.B20250104305
open DkLaw

def extRefs_A20260073029_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260073029", "28", 2⟩, ⟨"Indledning (hjemmel)", "A20260073029", "26", 1⟩]
def expectedExtFaults_A20260073029_0 : List ParaFault := []
theorem ext_verified_A20260073029_0 : checkExtParaRefsTo DkLaw.D.A20260073029.law extRefs_A20260073029_0 = expectedExtFaults_A20260073029_0 := by decide +kernel

end DkLaw.C.B20250104305
