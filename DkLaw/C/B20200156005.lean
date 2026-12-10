import DkLaw.Basic
import DkLaw.D.A20240057229

namespace DkLaw.C.B20200156005
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 32, stk. 1", "A20240057229", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20240057229", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20240057229", "3", 2⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.B20200156005
