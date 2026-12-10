import DkLaw.Basic
import DkLaw.D.A20240090729
import DkLaw.D.A20240124429
import DkLaw.D.B20230159905

namespace DkLaw.C.B20230145605
open DkLaw

def extRefs_A20240090729_0 : List ExtParaRef := [⟨"§ 19, stk. 1", "A20240090729", "2", 1⟩]
def expectedExtFaults_A20240090729_0 : List ParaFault := []
theorem ext_verified_A20240090729_0 : checkExtParaRefsTo DkLaw.D.A20240090729.law extRefs_A20240090729_0 = expectedExtFaults_A20240090729_0 := by decide +kernel

def extRefs_A20240124429_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20240124429", "4 a", 0⟩, ⟨"§ 7, stk. 1", "A20240124429", "2", 0⟩, ⟨"§ 7, stk. 1", "A20240124429", "2 a", 0⟩, ⟨"§ 7, stk. 1", "A20240124429", "2 b", 0⟩, ⟨"§ 7, stk. 3", "A20240124429", "1", 1⟩, ⟨"§ 8, stk. 1", "A20240124429", "8", 2⟩, ⟨"§ 8, stk. 1", "A20240124429", "8", 3⟩, ⟨"§ 8, stk. 4", "A20240124429", "8", 2⟩, ⟨"§ 9, stk. 1", "A20240124429", "2 a", 2⟩, ⟨"§ 15, stk. 1", "A20240124429", "2 a", 0⟩, ⟨"§ 15, stk. 1", "A20240124429", "2 b", 2⟩, ⟨"§ 18, stk. 2", "A20240124429", "8 a", 2⟩, ⟨"§ 21, stk. 1", "A20240124429", "8 c", 3⟩, ⟨"§ 21, stk. 4", "A20240124429", "8 c", 3⟩, ⟨"Indledning (hjemmel)", "A20240124429", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20240124429", "8 c", 5⟩, ⟨"Indledning (hjemmel)", "A20240124429", "10", 0⟩]
def expectedExtFaults_A20240124429_0 : List ParaFault := []
theorem ext_verified_A20240124429_0 : checkExtParaRefsTo DkLaw.D.A20240124429.law extRefs_A20240124429_0 = expectedExtFaults_A20240124429_0 := by decide +kernel

def extRefs_B20230159905_0 : List ExtParaRef := [⟨"§ 17", "B20230159905", "27", 0⟩, ⟨"§ 17", "B20230159905", "30", 3⟩, ⟨"§ 17", "B20230159905", "30", 4⟩]
def expectedExtFaults_B20230159905_0 : List ParaFault := []
theorem ext_verified_B20230159905_0 : checkExtParaRefsTo DkLaw.D.B20230159905.law extRefs_B20230159905_0 = expectedExtFaults_B20230159905_0 := by decide +kernel

end DkLaw.C.B20230145605
