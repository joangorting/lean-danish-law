import DkLaw.Basic
import DkLaw.D.A20240025429
import DkLaw.D.A20260068029

namespace DkLaw.C.A20240061130
open DkLaw

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"§ 4", "A20240025429", "35", 0⟩, ⟨"§ 5, stk. 3", "A20240025429", "45", 0⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := []
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 9", "A20260068029", "59 a", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.A20240061130
