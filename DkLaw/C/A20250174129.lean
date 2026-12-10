import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260001329

namespace DkLaw.C.A20250174129
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 69, stk. 1", "A20250129429", "132", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 9, stk. 3", "A20260001329", "11", 1⟩, ⟨"§ 9, stk. 3", "A20260001329", "20", 1⟩, ⟨"§ 9, stk. 3", "A20260001329", "20", 2⟩, ⟨"§ 9, stk. 3", "A20260001329", "20", 3⟩, ⟨"§ 9, stk. 3", "A20260001329", "20", 4⟩, ⟨"§ 9, stk. 3", "A20260001329", "20", 6⟩, ⟨"§ 9, stk. 3", "A20260001329", "20", 7⟩, ⟨"§ 9, stk. 3", "A20260001329", "21", 0⟩, ⟨"§ 9, stk. 3", "A20260001329", "22", 0⟩, ⟨"§ 9, stk. 3", "A20260001329", "28", 0⟩, ⟨"§ 9, stk. 3", "A20260001329", "29", 1⟩, ⟨"§ 9, stk. 3", "A20260001329", "29", 2⟩, ⟨"§ 9, stk. 3", "A20260001329", "29", 5⟩, ⟨"§ 9, stk. 3", "A20260001329", "47", 0⟩, ⟨"§ 9, stk. 3", "A20260001329", "56", 0⟩, ⟨"§ 9, stk. 4", "A20260001329", "16 a", 0⟩, ⟨"§ 10, stk. 3", "A20260001329", "60", 0⟩, ⟨"§ 70, stk. 6", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.A20250174129
