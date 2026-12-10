import DkLaw.Basic
import DkLaw.D.A20240103629
import DkLaw.D.A20250020629

namespace DkLaw.C.B20250106805
open DkLaw

def extRefs_A20240103629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240103629", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20240103629", "9", 4⟩, ⟨"Indledning (hjemmel)", "A20240103629", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21", 3⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21", 4⟩, ⟨"Indledning (hjemmel)", "A20240103629", "22", 2⟩]
def expectedExtFaults_A20240103629_0 : List ParaFault := []
theorem ext_verified_A20240103629_0 : checkExtParaRefsTo DkLaw.D.A20240103629.law extRefs_A20240103629_0 = expectedExtFaults_A20240103629_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 27, stk. 2", "A20250020629", "15", 1⟩, ⟨"§ 27, stk. 2", "A20250020629", "25", 3⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

end DkLaw.C.B20250106805
