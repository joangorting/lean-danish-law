import DkLaw.Basic
import DkLaw.D.A20240057229

namespace DkLaw.C.B20220060005
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 2", "A20240057229", "35", 1⟩, ⟨"§ 6, stk. 2", "A20240057229", "35", 1⟩, ⟨"§ 10, stk. 2", "A20240057229", "35", 0⟩, ⟨"Indledning (hjemmel)", "A20240057229", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20240057229", "3", 2⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.B20220060005
