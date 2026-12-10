import DkLaw.Basic
import DkLaw.D.A20240057229

namespace DkLaw.C.B20190092305
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240057229", "11 a", 1⟩, ⟨"§ 2, stk. 3", "A20240057229", "11 a", 1⟩, ⟨"§ 2, stk. 6", "A20240057229", "11 e", 0⟩, ⟨"§ 3, stk. 1", "A20240057229", "11 a", 1⟩, ⟨"§ 3, stk. 2", "A20240057229", "11 b", 1⟩, ⟨"§ 4", "A20240057229", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20240057229", "3", 1⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.B20190092305
