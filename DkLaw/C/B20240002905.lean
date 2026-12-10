import DkLaw.Basic
import DkLaw.D.A20250113629
import DkLaw.D.A20260080529

namespace DkLaw.C.B20240002905
open DkLaw

def extRefs_A20250113629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250113629", "13", 0⟩, ⟨"§ 4", "A20250113629", "29", 1⟩, ⟨"§ 10", "A20250113629", "30", 1⟩, ⟨"§ 11, stk. 2", "A20250113629", "30", 1⟩, ⟨"§ 13", "A20250113629", "29", 1⟩, ⟨"§ 19", "A20250113629", "29", 2⟩, ⟨"§ 27", "A20250113629", "29", 2⟩, ⟨"§ 28", "A20250113629", "29", 2⟩, ⟨"§ 32, stk. 1", "A20250113629", "28", 1⟩]
def expectedExtFaults_A20250113629_0 : List ParaFault := []
theorem ext_verified_A20250113629_0 : checkExtParaRefsTo DkLaw.D.A20250113629.law extRefs_A20250113629_0 = expectedExtFaults_A20250113629_0 := by decide +kernel

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 25", "A20260080529", "14", 0⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

end DkLaw.C.B20240002905
