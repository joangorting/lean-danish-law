import DkLaw.Basic
import DkLaw.D.A20250150029

namespace DkLaw.C.B20050093005
open DkLaw

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20250150029", "8 a", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20050093005
