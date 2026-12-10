import DkLaw.Basic
import DkLaw.D.A20230101029
import DkLaw.D.A20250129429
import DkLaw.D.A20260001329
import DkLaw.D.A20260011829
import DkLaw.D.A20260095329

namespace DkLaw.C.A20250113529
open DkLaw

def extRefs_A20230101029_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20230101029", "17", 4⟩]
def expectedExtFaults_A20230101029_0 : List ParaFault := []
theorem ext_verified_A20230101029_0 : checkExtParaRefsTo DkLaw.D.A20230101029.law extRefs_A20230101029_0 = expectedExtFaults_A20230101029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250129429", "68", 0⟩, ⟨"§ 4, stk. 1", "A20250129429", "70", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 6 a", "A20260001329", "5", 0⟩, ⟨"§ 6 a", "A20260001329", "2", 2⟩, ⟨"§ 14, stk. 1", "A20260001329", "64", 0⟩, ⟨"§ 14, stk. 1", "A20260001329", "64 a", 0⟩, ⟨"§ 105 a", "A20260001329", "9 b", 0⟩, ⟨"§ 105 a", "A20260001329", "9 c", 0⟩, ⟨"§ 105 c", "A20260001329", "9 b", 3⟩, ⟨"§ 105 d, stk. 1", "A20260001329", "9 b", 1⟩, ⟨"§ 105 e, stk. 1", "A20260001329", "9 b", 1⟩, ⟨"§ 105 f, stk. 2", "A20260001329", "9 b", 3⟩, ⟨"§ 105 j, stk. 4", "A20260001329", "9 c", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260011829", "126", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260095329", "7", 0⟩, ⟨"§ 1, stk. 3", "A20260095329", "8", 1⟩, ⟨"§ 1, stk. 3", "A20260095329", "8", 2⟩, ⟨"§ 1, stk. 3", "A20260095329", "26 c", 0⟩, ⟨"§ 1, stk. 3", "A20260095329", "21 b", 1⟩, ⟨"§ 1, stk. 3", "A20260095329", "31", 0⟩, ⟨"§ 1, stk. 3", "A20260095329", "22", 0⟩, ⟨"§ 1, stk. 3", "A20260095329", "23", 0⟩, ⟨"§ 1, stk. 3", "A20260095329", "25 c", 0⟩, ⟨"§ 1, stk. 3", "A20260095329", "25", 0⟩, ⟨"§ 1, stk. 3", "A20260095329", "25 b", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.A20250113529
