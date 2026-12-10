import DkLaw.Basic
import DkLaw.D.A20240057229

namespace DkLaw.C.B20070111605
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240057229", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20240057229", "13", 6⟩, ⟨"Indledning (hjemmel)", "A20240057229", "54", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.B20070111605
