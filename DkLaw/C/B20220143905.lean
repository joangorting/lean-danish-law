import DkLaw.Basic
import DkLaw.D.A20170001929
import DkLaw.D.A20250011629

namespace DkLaw.C.B20220143905
open DkLaw

def extRefs_A20170001929_0 : List ExtParaRef := [⟨"§ 16", "A20170001929", "7", 0⟩, ⟨"§ 16", "A20170001929", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20170001929", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20170001929", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20170001929", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20170001929", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20170001929", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20170001929", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20170001929", "9", 4⟩]
def expectedExtFaults_A20170001929_0 : List ParaFault := []
theorem ext_verified_A20170001929_0 : checkExtParaRefsTo DkLaw.D.A20170001929.law extRefs_A20170001929_0 = expectedExtFaults_A20170001929_0 := by decide +kernel

def extRefs_A20250011629_0 : List ExtParaRef := [⟨"§ 5, stk. 4", "A20250011629", "8", 1⟩]
def expectedExtFaults_A20250011629_0 : List ParaFault := []
theorem ext_verified_A20250011629_0 : checkExtParaRefsTo DkLaw.D.A20250011629.law extRefs_A20250011629_0 = expectedExtFaults_A20250011629_0 := by decide +kernel

end DkLaw.C.B20220143905
