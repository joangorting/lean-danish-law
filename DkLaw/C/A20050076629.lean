import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20210180729
import DkLaw.D.A20250129829

namespace DkLaw.C.A20050076629
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20210112229", "35", 1⟩, ⟨"§ 25, stk. 4", "A20210112229", "35", 1⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 25, stk. 2", "A20210180729", "104", 0⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 33, stk. 1", "A20250129829", "456", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20050076629
