import DkLaw.Basic
import DkLaw.D.A20240011629
import DkLaw.D.A20250024529
import DkLaw.D.A20250056929

namespace DkLaw.C.B20130058005
open DkLaw

def extRefs_A20240011629_0 : List ExtParaRef := [⟨"§ 7", "A20240011629", "2", 0⟩, ⟨"§ 7", "A20240011629", "3", 0⟩, ⟨"§ 7", "A20240011629", "4", 0⟩, ⟨"§ 7", "A20240011629", "7", 1⟩, ⟨"§ 7", "A20240011629", "7", 4⟩, ⟨"§ 7", "A20240011629", "15", 2⟩, ⟨"§ 7", "A20240011629", "17", 1⟩, ⟨"§ 7", "A20240011629", "21", 2⟩, ⟨"§ 7", "A20240011629", "21", 5⟩, ⟨"§ 15, stk. 2", "A20240011629", "7", 4⟩, ⟨"Indledning (hjemmel)", "A20240011629", "17 a", 0⟩]
def expectedExtFaults_A20240011629_0 : List ParaFault := []
theorem ext_verified_A20240011629_0 : checkExtParaRefsTo DkLaw.D.A20240011629.law extRefs_A20240011629_0 = expectedExtFaults_A20240011629_0 := by decide +kernel

def extRefs_A20250024529_0 : List ExtParaRef := [⟨"§ 3", "A20250024529", "19 d", 1⟩, ⟨"§ 3", "A20250024529", "22", 0⟩, ⟨"§ 3", "A20250024529", "18", 1⟩, ⟨"§ 3", "A20250024529", "18", 4⟩, ⟨"§ 3", "A20250024529", "18", 5⟩, ⟨"§ 14", "A20250024529", "10", 0⟩, ⟨"§ 14", "A20250024529", "17", 4⟩, ⟨"§ 14", "A20250024529", "18", 1⟩, ⟨"§ 14", "A20250024529", "19 a", 0⟩, ⟨"§ 14", "A20250024529", "19 d", 1⟩, ⟨"§ 14", "A20250024529", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20250024529", "19", 1⟩]
def expectedExtFaults_A20250024529_0 : List ParaFault := [⟨"§ 14", "A20250024529 § 10", "repealed_para"⟩, ⟨"§ 14", "A20250024529 § 17", "repealed_para"⟩]
theorem ext_verified_A20250024529_0 : checkExtParaRefsTo DkLaw.D.A20250024529.law extRefs_A20250024529_0 = expectedExtFaults_A20250024529_0 := by decide +kernel

def extRefs_A20250056929_0 : List ExtParaRef := [⟨"§ 8", "A20250056929", "24", 2⟩, ⟨"§ 8", "A20250056929", "24", 3⟩, ⟨"§ 8", "A20250056929", "24", 4⟩, ⟨"Indledning (hjemmel)", "A20250056929", "27", 0⟩]
def expectedExtFaults_A20250056929_0 : List ParaFault := []
theorem ext_verified_A20250056929_0 : checkExtParaRefsTo DkLaw.D.A20250056929.law extRefs_A20250056929_0 = expectedExtFaults_A20250056929_0 := by decide +kernel

end DkLaw.C.B20130058005
