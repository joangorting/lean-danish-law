import DkLaw.Basic
import DkLaw.D.A20250113529
import DkLaw.D.A20260001329

namespace DkLaw.C.B20190009805
open DkLaw

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250113529", "1", 2⟩, ⟨"§ 1, stk. 1", "A20250113529", "7", 2⟩, ⟨"§ 1, stk. 1", "A20250113529", "105 d", 1⟩, ⟨"§ 1, stk. 2", "A20250113529", "1", 2⟩, ⟨"§ 8", "A20250113529", "7", 2⟩, ⟨"§ 8", "A20250113529", "105 d", 1⟩, ⟨"§ 9, stk. 2", "A20250113529", "1", 2⟩, ⟨"§ 9, stk. 2", "A20250113529", "7", 2⟩, ⟨"§ 10, stk. 1", "A20250113529", "1", 2⟩, ⟨"§ 10, stk. 2", "A20250113529", "7", 2⟩, ⟨"§ 10, stk. 4", "A20250113529", "7", 2⟩, ⟨"§ 12, stk. 1", "A20250113529", "1", 2⟩, ⟨"§ 12, stk. 2", "A20250113529", "7", 2⟩, ⟨"§ 13", "A20250113529", "10", 1⟩, ⟨"§ 13", "A20250113529", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20250113529", "105 d", 4⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260001329", "9 b", 1⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B20190009805
