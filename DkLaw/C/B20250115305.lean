import DkLaw.Basic
import DkLaw.D.A20240057229
import DkLaw.D.A20240092729

namespace DkLaw.C.B20250115305
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 1", "A20240057229", "5 b", 2⟩, ⟨"§ 3, stk. 1", "A20240057229", "11 a", 1⟩, ⟨"§ 3, stk. 1", "A20240057229", "11 a", 2⟩, ⟨"§ 3, stk. 2", "A20240057229", "5 b", 1⟩, ⟨"§ 5", "A20240057229", "11 a", 1⟩, ⟨"§ 5", "A20240057229", "11 a", 2⟩, ⟨"§ 6, stk. 3", "A20240057229", "3", 0⟩, ⟨"§ 6, stk. 3", "A20240057229", "29", 0⟩, ⟨"§ 6, stk. 3", "A20240057229", "29 a", 0⟩, ⟨"§ 6, stk. 3", "A20240057229", "29 b", 0⟩, ⟨"§ 6, stk. 3", "A20240057229", "29 c", 0⟩, ⟨"Indledning (hjemmel)", "A20240057229", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20240057229", "5 b", 2⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 4", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20250115305
