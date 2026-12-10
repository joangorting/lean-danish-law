import DkLaw.Basic
import DkLaw.D.A20240057229
import DkLaw.D.A20240092729

namespace DkLaw.C.B20210244805
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 1", "A20240057229", "5 b", 1⟩, ⟨"§ 11", "A20240057229", "3", 0⟩, ⟨"§ 11", "A20240057229", "29", 0⟩, ⟨"§ 11", "A20240057229", "29 a", 0⟩, ⟨"§ 11", "A20240057229", "29 b", 0⟩, ⟨"§ 11", "A20240057229", "29 c", 0⟩, ⟨"Indledning (hjemmel)", "A20240057229", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20240057229", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20240057229", "5 b", 4⟩, ⟨"Indledning (hjemmel)", "A20240057229", "5 b", 8⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20240092729", "3", 0⟩, ⟨"§ 21, stk. 3", "A20240092729", "3", 0⟩, ⟨"§ 23, stk. 3", "A20240092729", "3", 0⟩, ⟨"§ 24, stk. 5", "A20240092729", "3", 0⟩, ⟨"§ 25, stk. 3", "A20240092729", "3", 0⟩, ⟨"§ 30, stk. 4", "A20240092729", "3", 0⟩, ⟨"§ 34, stk. 3", "A20240092729", "3", 0⟩, ⟨"§ 41, stk. 3", "A20240092729", "3", 0⟩, ⟨"§ 43, stk. 3", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20210244805
