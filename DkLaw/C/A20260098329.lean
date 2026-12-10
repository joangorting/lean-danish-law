import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260068029

namespace DkLaw.C.A20260098329
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 5 b", "A20240028029", "91", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 5 a, stk. 3", "A20260068029", "9", 3⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.A20260098329
