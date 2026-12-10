import DkLaw.Basic
import DkLaw.D.A20240090729
import DkLaw.D.A20240124429
import DkLaw.D.A20260068029
import DkLaw.D.B20230159905

namespace DkLaw.C.B20220111505
open DkLaw

def extRefs_A20240090729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240090729", "12", 0⟩, ⟨"§ 2, stk. 3", "A20240090729", "12", 0⟩, ⟨"§ 4, stk. 5", "A20240090729", "12", 0⟩, ⟨"§ 5, stk. 1", "A20240090729", "3", 4⟩, ⟨"§ 5, stk. 2", "A20240090729", "3", 1⟩, ⟨"§ 5, stk. 2", "A20240090729", "4", 3⟩, ⟨"§ 5, stk. 3", "A20240090729", "8", 1⟩, ⟨"§ 5, stk. 3", "A20240090729", "8", 2⟩, ⟨"§ 6, stk. 2", "A20240090729", "3", 1⟩, ⟨"§ 6, stk. 2", "A20240090729", "13", 3⟩, ⟨"§ 8, stk. 1", "A20240090729", "17 a", 5⟩, ⟨"§ 10, stk. 1", "A20240090729", "17 a", 7⟩, ⟨"§ 11, stk. 2", "A20240090729", "3", 1⟩, ⟨"§ 11, stk. 2", "A20240090729", "4", 3⟩]
def expectedExtFaults_A20240090729_0 : List ParaFault := []
theorem ext_verified_A20240090729_0 : checkExtParaRefsTo DkLaw.D.A20240090729.law extRefs_A20240090729_0 = expectedExtFaults_A20240090729_0 := by decide +kernel

def extRefs_A20240124429_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20240124429", "4 a", 0⟩]
def expectedExtFaults_A20240124429_0 : List ParaFault := []
theorem ext_verified_A20240124429_0 : checkExtParaRefsTo DkLaw.D.A20240124429.law extRefs_A20240124429_0 = expectedExtFaults_A20240124429_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20260068029", "59 b", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_B20230159905_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "B20230159905", "10", 0⟩]
def expectedExtFaults_B20230159905_0 : List ParaFault := []
theorem ext_verified_B20230159905_0 : checkExtParaRefsTo DkLaw.D.B20230159905.law extRefs_B20230159905_0 = expectedExtFaults_B20230159905_0 := by decide +kernel

end DkLaw.C.B20220111505
