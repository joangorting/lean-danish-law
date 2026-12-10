import DkLaw.Basic
import DkLaw.D.A20210068629
import DkLaw.D.A20240015229
import DkLaw.D.A20240090729
import DkLaw.D.A20240124429
import DkLaw.D.A20260068029

namespace DkLaw.C.B20220111605
open DkLaw

def extRefs_A20210068629_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20210068629", "10", 1⟩]
def expectedExtFaults_A20210068629_0 : List ParaFault := []
theorem ext_verified_A20210068629_0 : checkExtParaRefsTo DkLaw.D.A20210068629.law extRefs_A20210068629_0 = expectedExtFaults_A20210068629_0 := by decide +kernel

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240015229", "48 a", 2⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := [⟨"§ 2, stk. 1", "A20240015229 § 48 a", "missing_para"⟩]
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

def extRefs_A20240090729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240090729", "17 a", 1⟩, ⟨"§ 6, stk. 2", "A20240090729", "17 a", 1⟩, ⟨"§ 7, stk. 1", "A20240090729", "24", 0⟩, ⟨"§ 8, stk. 6", "A20240090729", "2", 4⟩, ⟨"§ 14, stk. 1", "A20240090729", "4", 1⟩, ⟨"§ 14, stk. 2", "A20240090729", "3", 1⟩, ⟨"§ 14, stk. 2", "A20240090729", "17 a", 7⟩, ⟨"§ 15, stk. 2", "A20240090729", "3", 1⟩, ⟨"§ 15, stk. 2", "A20240090729", "4", 3⟩, ⟨"§ 16, stk. 3", "A20240090729", "17 a", 1⟩]
def expectedExtFaults_A20240090729_0 : List ParaFault := []
theorem ext_verified_A20240090729_0 : checkExtParaRefsTo DkLaw.D.A20240090729.law extRefs_A20240090729_0 = expectedExtFaults_A20240090729_0 := by decide +kernel

def extRefs_A20240124429_0 : List ExtParaRef := [⟨"§ 15, stk. 2", "A20240124429", "4 a", 0⟩]
def expectedExtFaults_A20240124429_0 : List ParaFault := []
theorem ext_verified_A20240124429_0 : checkExtParaRefsTo DkLaw.D.A20240124429.law extRefs_A20240124429_0 = expectedExtFaults_A20240124429_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20260068029", "59 b", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20220111605
