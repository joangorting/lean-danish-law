import DkLaw.Basic
import DkLaw.D.A20230038629
import DkLaw.D.A20240043529

namespace DkLaw.C.A20250162030
open DkLaw

def extRefs_A20230038629_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "A20230038629", "17", 0⟩, ⟨"§ 10, stk. 1", "A20230038629", "19", 0⟩]
def expectedExtFaults_A20230038629_0 : List ParaFault := []
theorem ext_verified_A20230038629_0 : checkExtParaRefsTo DkLaw.D.A20230038629.law extRefs_A20230038629_0 = expectedExtFaults_A20230038629_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 5, stk. 5", "A20240043529", "103", 0⟩, ⟨"§ 6, stk. 3", "A20240043529", "103", 0⟩, ⟨"§ 9, stk. 3", "A20240043529", "103", 0⟩, ⟨"§ 10, stk. 2", "A20240043529", "103", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

end DkLaw.C.A20250162030
