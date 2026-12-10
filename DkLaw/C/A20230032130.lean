import DkLaw.Basic
import DkLaw.D.A20240057229
import DkLaw.D.A20250129829
import DkLaw.D.A20250154129

namespace DkLaw.C.A20230032130
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20240057229", "41 a", 0⟩, ⟨"§ 23, stk. 1", "A20240057229", "41 a", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 13, stk. 4", "A20250129829", "578", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20250154129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250154129", "5", 1⟩, ⟨"§ 1, stk. 2", "A20250154129", "5", 1⟩, ⟨"§ 10, stk. 2", "A20250154129", "10", 0⟩]
def expectedExtFaults_A20250154129_0 : List ParaFault := []
theorem ext_verified_A20250154129_0 : checkExtParaRefsTo DkLaw.D.A20250154129.law extRefs_A20250154129_0 = expectedExtFaults_A20250154129_0 := by decide +kernel

end DkLaw.C.A20230032130
