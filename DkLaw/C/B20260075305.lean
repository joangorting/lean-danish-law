import DkLaw.Basic
import DkLaw.D.A20250005230
import DkLaw.D.A20250020629

namespace DkLaw.C.B20260075305
open DkLaw

def extRefs_A20250005230_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20250005230", "19", 2⟩, ⟨"§ 10, stk. 1", "A20250005230", "11", 0⟩, ⟨"§ 10, stk. 1", "A20250005230", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20250005230", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20250005230", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20250005230", "35", 3⟩]
def expectedExtFaults_A20250005230_0 : List ParaFault := []
theorem ext_verified_A20250005230_0 : checkExtParaRefsTo DkLaw.D.A20250005230.law extRefs_A20250005230_0 = expectedExtFaults_A20250005230_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250020629", "33", 0⟩, ⟨"§ 1, stk. 1", "A20250020629", "35", 0⟩, ⟨"§ 1, stk. 1", "A20250020629", "3 b", 1⟩, ⟨"§ 1, stk. 1", "A20250020629", "11", 1⟩, ⟨"§ 1, stk. 1", "A20250020629", "9", 3⟩, ⟨"§ 1, stk. 1", "A20250020629", "18", 3⟩, ⟨"§ 1, stk. 1", "A20250020629", "10 a", 2⟩, ⟨"§ 1, stk. 1", "A20250020629", "19", 2⟩, ⟨"§ 1, stk. 2", "A20250020629", "33", 3⟩, ⟨"§ 1, stk. 2", "A20250020629", "35", 3⟩, ⟨"§ 1, stk. 4", "A20250020629", "33", 2⟩, ⟨"§ 1, stk. 4", "A20250020629", "35", 2⟩, ⟨"§ 2, stk. 1", "A20250020629", "3 b", 1⟩, ⟨"§ 2, stk. 1", "A20250020629", "3", 1⟩, ⟨"§ 6, stk. 1", "A20250020629", "10 a", 2⟩, ⟨"§ 10, stk. 1", "A20250020629", "3 b", 0⟩, ⟨"§ 11, stk. 1", "A20250020629", "33", 3⟩, ⟨"§ 11, stk. 1", "A20250020629", "35", 3⟩, ⟨"§ 12, stk. 6", "A20250020629", "32", 3⟩, ⟨"§ 12, stk. 6", "A20250020629", "33", 2⟩, ⟨"Indledning (hjemmel)", "A20250020629", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20250020629", "33", 2⟩, ⟨"Indledning (hjemmel)", "A20250020629", "33", 3⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20250020629 § 18, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

end DkLaw.C.B20260075305
