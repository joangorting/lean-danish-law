import DkLaw.Basic
import DkLaw.D.A20230039529
import DkLaw.D.A20260097029
import DkLaw.D.A20260097529

namespace DkLaw.C.A20230045530
open DkLaw

def extRefs_A20230039529_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20230039529", "7", 3⟩, ⟨"§ 4, stk. 1", "A20230039529", "7", 4⟩, ⟨"§ 6, stk. 2", "A20230039529", "7", 3⟩]
def expectedExtFaults_A20230039529_0 : List ParaFault := []
theorem ext_verified_A20230039529_0 : checkExtParaRefsTo DkLaw.D.A20230039529.law extRefs_A20230039529_0 = expectedExtFaults_A20230039529_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260097029", "72 d", 0⟩, ⟨"§ 1, stk. 4", "A20260097029", "72 d", 0⟩, ⟨"§ 2", "A20260097029", "39 b", 5⟩, ⟨"§ 2", "A20260097029", "42", 1⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20260097529", "25", 0⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

end DkLaw.C.A20230045530
