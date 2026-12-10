import DkLaw.Basic
import DkLaw.D.A20240011629
import DkLaw.D.A20250129429

namespace DkLaw.C.B20200128205
open DkLaw

def extRefs_A20240011629_0 : List ExtParaRef := [⟨"§ 27", "A20240011629", "14 a", 2⟩, ⟨"§ 29", "A20240011629", "14 a", 2⟩, ⟨"§ 29", "A20240011629", "14 a", 3⟩, ⟨"Indledning (hjemmel)", "A20240011629", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240011629", "14 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240011629", "18", 2⟩, ⟨"Indledning (hjemmel)", "A20240011629", "18", 3⟩]
def expectedExtFaults_A20240011629_0 : List ParaFault := []
theorem ext_verified_A20240011629_0 : checkExtParaRefsTo DkLaw.D.A20240011629.law extRefs_A20240011629_0 = expectedExtFaults_A20240011629_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 27", "A20250129429", "152", 0⟩, ⟨"§ 27", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20200128205
