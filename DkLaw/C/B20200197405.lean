import DkLaw.Basic
import DkLaw.D.A20240028029

namespace DkLaw.C.B20200197405
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240028029", "6", 0⟩, ⟨"§ 2, stk. 1", "A20240028029", "97", 0⟩, ⟨"§ 2, stk. 4", "A20240028029", "97", 2⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

end DkLaw.C.B20200197405
