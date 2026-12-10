import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20240057229

namespace DkLaw.C.A20180021929
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 33 a, stk. 3", "A20240043529", "45", 0⟩, ⟨"§ 33 a, stk. 3", "A20240043529", "47", 0⟩, ⟨"§ 33 a, stk. 3", "A20240043529", "49", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 17", "A20240057229", "15", 2⟩, ⟨"§ 18, stk. 1", "A20240057229", "14", 0⟩, ⟨"§ 18, stk. 4", "A20240057229", "14", 0⟩, ⟨"§ 18, stk. 5", "A20240057229", "17", 0⟩, ⟨"§ 19 a, stk. 2", "A20240057229", "49", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.A20180021929
