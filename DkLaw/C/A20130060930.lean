import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20240057229

namespace DkLaw.C.A20130060930
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 11, stk. 4", "A20240043529", "57", 0⟩, ⟨"§ 11, stk. 4", "A20240043529", "58", 0⟩, ⟨"§ 11, stk. 4", "A20240043529", "51", 1⟩, ⟨"§ 11, stk. 4", "A20240043529", "51", 2⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20240057229", "11 g", 4⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := [⟨"§ 4, stk. 2", "A20240057229 § 11 g", "repealed_para"⟩]
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.A20130060930
