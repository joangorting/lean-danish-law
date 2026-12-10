import DkLaw.Basic
import DkLaw.D.A20170051029
import DkLaw.D.A20260080529
import DkLaw.D.A20260097029

namespace DkLaw.C.A20170093929
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20170051029", "27", 0⟩, ⟨"§ 5, stk. 3", "A20170051029", "27 a", 0⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 1, stk. 7", "A20260080529", "109 a", 12⟩, ⟨"§ 1, stk. 8", "A20260080529", "109 a", 12⟩, ⟨"§ 3, stk. 3", "A20260080529", "109", 3⟩, ⟨"§ 5, stk. 4", "A20260080529", "109", 3⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.A20170093929
