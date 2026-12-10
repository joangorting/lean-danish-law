import DkLaw.Basic
import DkLaw.D.A20240057229

namespace DkLaw.C.B20190031205
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 10", "A20240057229", "11", 0⟩, ⟨"§ 10", "A20240057229", "16", 0⟩, ⟨"§ 18, stk. 7", "A20240057229", "36", 1⟩, ⟨"§ 19, stk. 5", "A20240057229", "36", 1⟩, ⟨"§ 21", "A20240057229", "22", 0⟩, ⟨"§ 21", "A20240057229", "23", 0⟩, ⟨"§ 35, stk. 1", "A20240057229", "24", 0⟩, ⟨"Indledning (hjemmel)", "A20240057229", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20240057229", "5 j", 4⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := [⟨"§ 21", "A20240057229 § 22", "repealed_para"⟩, ⟨"§ 21", "A20240057229 § 23", "repealed_para"⟩]
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.B20190031205
