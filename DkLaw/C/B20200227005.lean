import DkLaw.Basic
import DkLaw.D.A20240028029

namespace DkLaw.C.B20200227005
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20240028029", "133", 2⟩, ⟨"§ 11, stk. 1", "A20240028029", "133", 3⟩, ⟨"§ 11, stk. 1", "A20240028029", "133", 4⟩, ⟨"§ 11, stk. 3", "A20240028029", "133", 3⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

end DkLaw.C.B20200227005
