import DkLaw.Basic
import DkLaw.D.A20240011629
import DkLaw.D.A20250056929

namespace DkLaw.C.B20250085505
open DkLaw

def extRefs_A20240011629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240011629", "2", 1⟩, ⟨"§ 2, stk. 1", "A20240011629", "2", 2⟩, ⟨"§ 21, stk. 1", "A20240011629", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20240011629", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240011629", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20240011629", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20240011629", "18", 2⟩]
def expectedExtFaults_A20240011629_0 : List ParaFault := []
theorem ext_verified_A20240011629_0 : checkExtParaRefsTo DkLaw.D.A20240011629.law extRefs_A20240011629_0 = expectedExtFaults_A20240011629_0 := by decide +kernel

def extRefs_A20250056929_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250056929", "24", 3⟩, ⟨"§ 2, stk. 1", "A20250056929", "24", 4⟩, ⟨"§ 21, stk. 1", "A20250056929", "24", 0⟩]
def expectedExtFaults_A20250056929_0 : List ParaFault := []
theorem ext_verified_A20250056929_0 : checkExtParaRefsTo DkLaw.D.A20250056929.law extRefs_A20250056929_0 = expectedExtFaults_A20250056929_0 := by decide +kernel

end DkLaw.C.B20250085505
