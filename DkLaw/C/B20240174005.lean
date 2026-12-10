import DkLaw.Basic
import DkLaw.D.A20240057229
import DkLaw.D.A20260046529

namespace DkLaw.C.B20240174005
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20240057229", "15", 17⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := [⟨"§ 9, stk. 2", "A20240057229 § 15, stk. 17", "stk_out_of_range"⟩]
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 1", "A20260046529", "20", 1⟩, ⟨"§ 4, stk. 1", "A20260046529", "21", 1⟩, ⟨"§ 8, stk. 1", "A20260046529", "20", 1⟩, ⟨"§ 9, stk. 2", "A20260046529", "14 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260046529", "22 b", 9⟩, ⟨"Indledning (hjemmel)", "A20260046529", "26 a", 0⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

end DkLaw.C.B20240174005
