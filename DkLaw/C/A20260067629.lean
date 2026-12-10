import DkLaw.Basic
import DkLaw.D.A20230042429
import DkLaw.D.A20260067529

namespace DkLaw.C.A20260067629
open DkLaw

def extRefs_A20230042429_0 : List ExtParaRef := [⟨"§ 22, stk. 1", "A20230042429", "5", 5⟩]
def expectedExtFaults_A20230042429_0 : List ParaFault := []
theorem ext_verified_A20230042429_0 : checkExtParaRefsTo DkLaw.D.A20230042429.law extRefs_A20230042429_0 = expectedExtFaults_A20230042429_0 := by decide +kernel

def extRefs_A20260067529_0 : List ExtParaRef := [⟨"§ 8, stk. 5", "A20260067529", "5", 0⟩, ⟨"§ 9 a", "A20260067529", "3 a", 0⟩]
def expectedExtFaults_A20260067529_0 : List ParaFault := []
theorem ext_verified_A20260067529_0 : checkExtParaRefsTo DkLaw.D.A20260067529.law extRefs_A20260067529_0 = expectedExtFaults_A20260067529_0 := by decide +kernel

end DkLaw.C.A20260067629
