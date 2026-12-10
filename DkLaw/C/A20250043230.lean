import DkLaw.Basic
import DkLaw.D.A20240057229
import DkLaw.D.A20240092729
import DkLaw.D.A20250024529

namespace DkLaw.C.A20250043230
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20240057229", "24", 1⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20240092729", "65", 1⟩, ⟨"§ 6, stk. 1", "A20240092729", "16", 1⟩, ⟨"§ 6, stk. 1", "A20240092729", "17", 1⟩, ⟨"§ 6, stk. 1", "A20240092729", "65 b", 1⟩, ⟨"§ 6, stk. 1", "A20240092729", "15", 1⟩, ⟨"§ 6, stk. 2", "A20240092729", "65", 1⟩, ⟨"§ 6, stk. 2", "A20240092729", "16", 1⟩, ⟨"§ 6, stk. 2", "A20240092729", "17", 1⟩, ⟨"§ 6, stk. 2", "A20240092729", "65 b", 1⟩, ⟨"§ 6, stk. 2", "A20240092729", "15", 1⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20250024529_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250024529", "16 a", 1⟩]
def expectedExtFaults_A20250024529_0 : List ParaFault := []
theorem ext_verified_A20250024529_0 : checkExtParaRefsTo DkLaw.D.A20250024529.law extRefs_A20250024529_0 = expectedExtFaults_A20250024529_0 := by decide +kernel

end DkLaw.C.A20250043230
