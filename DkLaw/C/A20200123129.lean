import DkLaw.Basic
import DkLaw.D.A20190077429
import DkLaw.D.A20210134729
import DkLaw.D.A20210180729
import DkLaw.D.A20240124329

namespace DkLaw.C.A20200123129
open DkLaw

def extRefs_A20190077429_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20190077429", "23", 1⟩, ⟨"§ 3, stk. 2", "A20190077429", "23", 2⟩]
def expectedExtFaults_A20190077429_0 : List ParaFault := []
theorem ext_verified_A20190077429_0 : checkExtParaRefsTo DkLaw.D.A20190077429.law extRefs_A20190077429_0 = expectedExtFaults_A20190077429_0 := by decide +kernel

def extRefs_A20210134729_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20210134729", "61", 0⟩, ⟨"§ 4, stk. 1", "A20210134729", "5", 0⟩, ⟨"§ 4, stk. 1", "A20210134729", "10", 0⟩, ⟨"§ 4, stk. 1", "A20210134729", "11", 2⟩]
def expectedExtFaults_A20210134729_0 : List ParaFault := []
theorem ext_verified_A20210134729_0 : checkExtParaRefsTo DkLaw.D.A20210134729.law extRefs_A20210134729_0 = expectedExtFaults_A20210134729_0 := by decide +kernel

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20210180729", "2", 0⟩, ⟨"§ 3, stk. 3", "A20210180729", "2", 0⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240124329", "11 a", 0⟩, ⟨"§ 1, stk. 2", "A20240124329", "12", 0⟩, ⟨"§ 1, stk. 2", "A20240124329", "12 a", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

end DkLaw.C.A20200123129
