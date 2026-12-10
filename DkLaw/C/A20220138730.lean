import DkLaw.Basic
import DkLaw.D.A20250128629
import DkLaw.D.A20260046529
import DkLaw.D.A20260054429

namespace DkLaw.C.A20220138730
open DkLaw

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20250128629", "7 b", 1⟩, ⟨"§ 8, stk. 2", "A20250128629", "7 c", 2⟩, ⟨"§ 8, stk. 3", "A20250128629", "7", 0⟩, ⟨"§ 8, stk. 3", "A20250128629", "7 c", 1⟩, ⟨"§ 16, stk. 1", "A20250128629", "7 b", 1⟩, ⟨"§ 16, stk. 2", "A20250128629", "7", 0⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260046529", "20", 1⟩, ⟨"§ 9", "A20260046529", "21", 1⟩, ⟨"§ 17, stk. 1", "A20260046529", "21", 1⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260054429", "6 a", 4⟩, ⟨"§ 6, stk. 2", "A20260054429", "6 b", 2⟩, ⟨"§ 6, stk. 3", "A20260054429", "6", 0⟩, ⟨"§ 6, stk. 3", "A20260054429", "6 b", 1⟩, ⟨"§ 14, stk. 1", "A20260054429", "6 a", 4⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.A20220138730
