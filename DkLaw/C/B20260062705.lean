import DkLaw.Basic
import DkLaw.D.A20250175830
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260062705
open DkLaw

def extRefs_A20250175830_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250175830", "6", 0⟩, ⟨"§ 1, stk. 2", "A20250175830", "34", 0⟩]
def expectedExtFaults_A20250175830_0 : List ParaFault := []
theorem ext_verified_A20250175830_0 : checkExtParaRefsTo DkLaw.D.A20250175830.law extRefs_A20250175830_0 = expectedExtFaults_A20250175830_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2", "A20260089629", "46", 2⟩, ⟨"§ 2", "A20260089629", "47", 1⟩, ⟨"§ 10, stk. 4", "A20260089629", "46", 2⟩, ⟨"§ 10, stk. 4", "A20260089629", "47", 1⟩, ⟨"§ 10, stk. 4", "A20260089629", "2", 0⟩, ⟨"§ 10, stk. 5", "A20260089629", "46", 2⟩, ⟨"§ 10, stk. 5", "A20260089629", "47", 1⟩, ⟨"§ 10, stk. 5", "A20260089629", "2", 0⟩, ⟨"§ 12, stk. 4", "A20260089629", "46", 2⟩, ⟨"§ 12, stk. 4", "A20260089629", "47", 1⟩, ⟨"§ 12, stk. 4", "A20260089629", "2", 0⟩, ⟨"§ 13, stk. 3", "A20260089629", "46", 2⟩, ⟨"§ 13, stk. 3", "A20260089629", "47", 1⟩, ⟨"§ 13, stk. 3", "A20260089629", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "48 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "48 b", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260062705
