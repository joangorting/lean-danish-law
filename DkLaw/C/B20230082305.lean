import DkLaw.Basic
import DkLaw.D.A20250011629
import DkLaw.D.A20250044829

namespace DkLaw.C.B20230082305
open DkLaw

def extRefs_A20250011629_0 : List ExtParaRef := [⟨"§ 2", "A20250011629", "18", 0⟩, ⟨"§ 2", "A20250011629", "19", 0⟩, ⟨"§ 2", "A20250011629", "23", 0⟩, ⟨"§ 2", "A20250011629", "24", 0⟩]
def expectedExtFaults_A20250011629_0 : List ParaFault := []
theorem ext_verified_A20250011629_0 : checkExtParaRefsTo DkLaw.D.A20250011629.law extRefs_A20250011629_0 = expectedExtFaults_A20250011629_0 := by decide +kernel

def extRefs_A20250044829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250044829", "25 c", 0⟩]
def expectedExtFaults_A20250044829_0 : List ParaFault := []
theorem ext_verified_A20250044829_0 : checkExtParaRefsTo DkLaw.D.A20250044829.law extRefs_A20250044829_0 = expectedExtFaults_A20250044829_0 := by decide +kernel

end DkLaw.C.B20230082305
