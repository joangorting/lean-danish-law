import DkLaw.Basic
import DkLaw.D.A20250020629
import DkLaw.D.A20260043329

namespace DkLaw.C.B20260113805
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250020629", "29", 0⟩, ⟨"§ 1, stk. 1", "A20250020629", "34", 0⟩, ⟨"§ 1, stk. 1", "A20250020629", "35 b", 0⟩, ⟨"§ 1, stk. 1", "A20250020629", "37", 0⟩, ⟨"§ 1, stk. 1", "A20250020629", "42", 0⟩, ⟨"§ 1, stk. 2", "A20250020629", "10", 5⟩, ⟨"§ 1, stk. 3", "A20250020629", "13 a", 0⟩, ⟨"§ 1, stk. 3", "A20250020629", "2", 1⟩, ⟨"§ 1, stk. 4", "A20250020629", "15", 0⟩, ⟨"§ 1, stk. 4", "A20250020629", "2", 1⟩, ⟨"§ 1, stk. 5", "A20250020629", "11", 1⟩, ⟨"§ 3, stk. 1", "A20250020629", "1 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250020629", "49 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250020629", "50", 1⟩, ⟨"Indledning (hjemmel)", "A20250020629", "50", 2⟩, ⟨"Indledning (hjemmel)", "A20250020629", "50", 3⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20260043329", "2", 0⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

end DkLaw.C.B20260113805
