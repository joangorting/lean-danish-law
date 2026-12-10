import DkLaw.Basic
import DkLaw.D.A20240057229

namespace DkLaw.C.B20240044005
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240057229", "1", 1⟩, ⟨"§ 1, stk. 1", "A20240057229", "1", 2⟩, ⟨"§ 1, stk. 1", "A20240057229", "29", 1⟩, ⟨"§ 1, stk. 1", "A20240057229", "29", 3⟩, ⟨"§ 3, stk. 1", "A20240057229", "11 a", 1⟩, ⟨"§ 4, stk. 1", "A20240057229", "5 a", 1⟩, ⟨"§ 4, stk. 1", "A20240057229", "5 b", 1⟩, ⟨"§ 5, stk. 1", "A20240057229", "11", 4⟩, ⟨"§ 5, stk. 1", "A20240057229", "11 a", 1⟩, ⟨"§ 7, stk. 2", "A20240057229", "23 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240057229", "3", 1⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.B20240044005
