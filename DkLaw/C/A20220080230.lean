import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20240114929

namespace DkLaw.C.A20220080230
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20240043529", "103", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20240114929", "37", 0⟩, ⟨"§ 7, stk. 2", "A20240114929", "38", 0⟩, ⟨"§ 7, stk. 2", "A20240114929", "40", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

end DkLaw.C.A20220080230
