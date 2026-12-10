import DkLaw.Basic
import DkLaw.D.A20230109129
import DkLaw.D.A20240043529

namespace DkLaw.C.A20250053529
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 5", "A20230109129", "38", 0⟩, ⟨"§ 14, stk. 2", "A20230109129", "33", 0⟩, ⟨"§ 14, stk. 2", "A20230109129", "37", 0⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 7", "A20240043529", "106", 1⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

end DkLaw.C.A20250053529
