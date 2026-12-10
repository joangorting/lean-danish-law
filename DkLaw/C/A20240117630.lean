import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20240046029

namespace DkLaw.C.A20240117630
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20210128429", "3", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240046029", "2", 1⟩, ⟨"§ 2, stk. 1", "A20240046029", "43", 1⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

end DkLaw.C.A20240117630
