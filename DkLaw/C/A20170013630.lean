import DkLaw.Basic
import DkLaw.D.A20240015129
import DkLaw.D.A20240043529
import DkLaw.D.A20240105029

namespace DkLaw.C.A20170013630
open DkLaw

def extRefs_A20240015129_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240015129", "21", 0⟩]
def expectedExtFaults_A20240015129_0 : List ParaFault := []
theorem ext_verified_A20240015129_0 : checkExtParaRefsTo DkLaw.D.A20240015129.law extRefs_A20240015129_0 = expectedExtFaults_A20240015129_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240043529", "3", 0⟩, ⟨"§ 4, stk. 1", "A20240043529", "12", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240105029", "10", 0⟩, ⟨"§ 3, stk. 2", "A20240105029", "10", 0⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := []
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

end DkLaw.C.A20170013630
