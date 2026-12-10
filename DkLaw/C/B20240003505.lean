import DkLaw.Basic
import DkLaw.D.A20250113529
import DkLaw.D.A20260001329
import DkLaw.D.A20260080529
import DkLaw.D.A20260089629

namespace DkLaw.C.B20240003505
open DkLaw

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"§ 15, stk. 3", "A20250113529", "67", 4⟩, ⟨"Indledning (hjemmel)", "A20250113529", "69", 0⟩, ⟨"Indledning (hjemmel)", "A20250113529", "105 h", 12⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20260001329", "9 b", 3⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260080529", "30", 0⟩, ⟨"§ 4, stk. 2", "A20260080529", "62", 1⟩, ⟨"§ 4, stk. 2", "A20260080529", "100", 6⟩, ⟨"§ 15, stk. 3", "A20260080529", "61", 4⟩, ⟨"§ 15, stk. 3", "A20260080529", "100", 1⟩, ⟨"Indledning (hjemmel)", "A20260080529", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20260080529", "100", 7⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "74", 2⟩, ⟨"§ 1, stk. 1", "A20260089629", "75", 4⟩, ⟨"§ 1, stk. 1", "A20260089629", "79", 2⟩, ⟨"§ 1, stk. 1", "A20260089629", "87", 4⟩, ⟨"§ 1, stk. 1", "A20260089629", "75", 2⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20240003505
