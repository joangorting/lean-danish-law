import DkLaw.Basic
import DkLaw.D.A20250000529
import DkLaw.D.A20260001329

namespace DkLaw.C.B20240150205
open DkLaw

def extRefs_A20250000529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250000529", "11", 1⟩, ⟨"§ 1, stk. 2", "A20250000529", "11", 2⟩, ⟨"§ 1, stk. 3", "A20250000529", "11", 4⟩, ⟨"§ 2, stk. 1", "A20250000529", "11", 6⟩, ⟨"§ 2, stk. 1", "A20250000529", "11", 1⟩, ⟨"§ 2, stk. 1", "A20250000529", "11", 2⟩, ⟨"§ 2, stk. 1", "A20250000529", "11", 3⟩, ⟨"§ 2, stk. 1", "A20250000529", "11", 4⟩, ⟨"Indledning (hjemmel)", "A20250000529", "11", 7⟩, ⟨"Indledning (hjemmel)", "A20250000529", "13", 4⟩]
def expectedExtFaults_A20250000529_0 : List ParaFault := []
theorem ext_verified_A20250000529_0 : checkExtParaRefsTo DkLaw.D.A20250000529.law extRefs_A20250000529_0 = expectedExtFaults_A20250000529_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260001329", "60", 0⟩, ⟨"§ 2, stk. 2", "A20260001329", "60", 0⟩, ⟨"§ 3", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B20240150205
