import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20210180729
import DkLaw.D.A20250129829

namespace DkLaw.C.B20110080805
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 9, stk. 1", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20210180729", "54 a", 2⟩, ⟨"§ 9, stk. 2", "A20210180729", "11", 2⟩, ⟨"§ 11, stk. 1", "A20210180729", "39", 1⟩, ⟨"§ 11, stk. 3", "A20210180729", "39", 1⟩, ⟨"§ 22, stk. 3", "A20210180729", "50", 0⟩, ⟨"§ 24, stk. 1", "A20210180729", "2", 3⟩, ⟨"§ 26", "A20210180729", "54 a", 1⟩, ⟨"§ 26", "A20210180729", "54 a", 2⟩, ⟨"§ 27", "A20210180729", "45", 0⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 19", "A20250129829", "127", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20110080805
