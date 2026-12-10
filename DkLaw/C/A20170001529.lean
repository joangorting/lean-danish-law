import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20260028529

namespace DkLaw.C.A20170001529
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 7 a, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 7 a, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 7 a, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 7 a, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260028529", "38", 0⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.A20170001529
