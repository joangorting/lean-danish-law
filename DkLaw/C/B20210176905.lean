import DkLaw.Basic
import DkLaw.D.A20240028029

namespace DkLaw.C.B20210176905
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240028029", "49", 0⟩, ⟨"§ 6, stk. 1", "A20240028029", "133", 3⟩, ⟨"§ 8, stk. 1", "A20240028029", "133", 2⟩, ⟨"§ 8, stk. 1", "A20240028029", "133", 3⟩, ⟨"§ 8, stk. 1", "A20240028029", "136", 0⟩, ⟨"§ 9, stk. 1", "A20240028029", "136", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

end DkLaw.C.B20210176905
