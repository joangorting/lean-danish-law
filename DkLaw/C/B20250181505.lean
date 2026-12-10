import DkLaw.Basic
import DkLaw.D.A20170051129
import DkLaw.D.A20260067529
import DkLaw.D.A20260067629

namespace DkLaw.C.B20250181505
open DkLaw

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20170051129", "5", 4⟩, ⟨"§ 6, stk. 3", "A20170051129", "5", 5⟩, ⟨"§ 12, stk. 3", "A20170051129", "5", 4⟩, ⟨"§ 12, stk. 3", "A20170051129", "5", 5⟩, ⟨"Indledning (hjemmel)", "A20170051129", "3", 3⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

def extRefs_A20260067529_0 : List ExtParaRef := [⟨"§ 9, stk. 6", "A20260067529", "3 a", 0⟩, ⟨"§ 20, stk. 3", "A20260067529", "24", 0⟩]
def expectedExtFaults_A20260067529_0 : List ParaFault := []
theorem ext_verified_A20260067529_0 : checkExtParaRefsTo DkLaw.D.A20260067529.law extRefs_A20260067529_0 = expectedExtFaults_A20260067529_0 := by decide +kernel

def extRefs_A20260067629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260067629", "8", 2⟩, ⟨"§ 2, stk. 2", "A20260067629", "8", 2⟩, ⟨"§ 4, stk. 1", "A20260067629", "11", 3⟩, ⟨"§ 4, stk. 1", "A20260067629", "12", 1⟩, ⟨"§ 4, stk. 1", "A20260067629", "13", 0⟩, ⟨"§ 4, stk. 1", "A20260067629", "13 b", 0⟩, ⟨"§ 4, stk. 2", "A20260067629", "11", 1⟩, ⟨"§ 4, stk. 2", "A20260067629", "13", 0⟩, ⟨"§ 5, stk. 1", "A20260067629", "9", 0⟩, ⟨"§ 5, stk. 1", "A20260067629", "10", 0⟩, ⟨"§ 5, stk. 1", "A20260067629", "11", 0⟩, ⟨"§ 5, stk. 1", "A20260067629", "13", 0⟩, ⟨"§ 9, stk. 3", "A20260067629", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20260067629", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20260067629", "8", 5⟩, ⟨"Indledning (hjemmel)", "A20260067629", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20260067629", "13 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260067629", "14 e", 0⟩]
def expectedExtFaults_A20260067629_0 : List ParaFault := []
theorem ext_verified_A20260067629_0 : checkExtParaRefsTo DkLaw.D.A20260067629.law extRefs_A20260067629_0 = expectedExtFaults_A20260067629_0 := by decide +kernel

end DkLaw.C.B20250181505
