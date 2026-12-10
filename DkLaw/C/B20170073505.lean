import DkLaw.Basic
import DkLaw.D.A20240057229

namespace DkLaw.C.B20170073505
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240057229", "11 b", 0⟩, ⟨"§ 1, stk. 1", "A20240057229", "15", 0⟩, ⟨"§ 1, stk. 1", "A20240057229", "35", 1⟩, ⟨"§ 2, stk. 1", "A20240057229", "35", 1⟩, ⟨"§ 2, stk. 2", "A20240057229", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20240057229", "54 b", 6⟩, ⟨"Indledning (hjemmel)", "A20240057229", "54 b", 7⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.B20170073505
