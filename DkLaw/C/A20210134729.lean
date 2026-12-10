import DkLaw.Basic
import DkLaw.D.A20190077429
import DkLaw.D.A20210112229
import DkLaw.D.A20210180729
import DkLaw.D.A20250129829

namespace DkLaw.C.A20210134729
open DkLaw

def extRefs_A20190077429_0 : List ExtParaRef := [⟨"§ 30, stk. 2", "A20190077429", "37", 0⟩, ⟨"§ 30, stk. 2", "A20190077429", "52", 0⟩]
def expectedExtFaults_A20190077429_0 : List ParaFault := []
theorem ext_verified_A20190077429_0 : checkExtParaRefsTo DkLaw.D.A20190077429.law extRefs_A20190077429_0 = expectedExtFaults_A20190077429_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 18, stk. 2", "A20210112229", "1", 1⟩, ⟨"§ 18, stk. 2", "A20210112229", "5", 0⟩, ⟨"§ 18, stk. 2", "A20210112229", "7", 0⟩, ⟨"§ 20, stk. 2", "A20210112229", "5", 0⟩, ⟨"§ 20, stk. 2", "A20210112229", "7", 0⟩, ⟨"§ 62, stk. 2", "A20210112229", "42", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 22, stk. 4", "A20210180729", "92", 1⟩, ⟨"§ 25, stk. 2", "A20210180729", "104", 0⟩, ⟨"§ 84, stk. 1", "A20210180729", "2", 0⟩, ⟨"§ 96, stk. 1", "A20210180729", "2", 0⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 32, stk. 1", "A20250129829", "226", 0⟩, ⟨"§ 84, stk. 1", "A20250129829", "235", 0⟩, ⟨"§ 84, stk. 1", "A20250129829", "236", 0⟩, ⟨"§ 84, stk. 1", "A20250129829", "226", 0⟩, ⟨"§ 96, stk. 3", "A20250129829", "226", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20210134729
