import DkLaw.Basic
import DkLaw.D.A20200011629
import DkLaw.D.A20240005329

namespace DkLaw.C.B20140142605
open DkLaw

def extRefs_A20200011629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20200011629", "10", 1⟩, ⟨"§ 2, stk. 1", "A20200011629", "10", 2⟩, ⟨"§ 2, stk. 1", "A20200011629", "10", 3⟩, ⟨"§ 2, stk. 1", "A20200011629", "10", 4⟩, ⟨"§ 2, stk. 1", "A20200011629", "29", 1⟩, ⟨"§ 2, stk. 2", "A20200011629", "7", 0⟩, ⟨"§ 2, stk. 4", "A20200011629", "29", 0⟩, ⟨"§ 2, stk. 4", "A20200011629", "29", 1⟩, ⟨"§ 3, stk. 1", "A20200011629", "6", 1⟩, ⟨"§ 3, stk. 1", "A20200011629", "10", 0⟩, ⟨"§ 3, stk. 1", "A20200011629", "10", 1⟩, ⟨"§ 3, stk. 1", "A20200011629", "10", 2⟩, ⟨"§ 3, stk. 1", "A20200011629", "10", 3⟩, ⟨"§ 3, stk. 2", "A20200011629", "6", 1⟩, ⟨"§ 3, stk. 3", "A20200011629", "6", 1⟩, ⟨"§ 3, stk. 3", "A20200011629", "10", 0⟩, ⟨"§ 3, stk. 4", "A20200011629", "29", 1⟩, ⟨"§ 4", "A20200011629", "10", 0⟩, ⟨"§ 4", "A20200011629", "29", 0⟩, ⟨"§ 6, stk. 1", "A20200011629", "29", 0⟩, ⟨"§ 7, stk. 3", "A20200011629", "6", 1⟩, ⟨"§ 7, stk. 3", "A20200011629", "10", 0⟩, ⟨"§ 8, stk. 2", "A20200011629", "29", 2⟩, ⟨"§ 8, stk. 3", "A20200011629", "29", 2⟩, ⟨"§ 9, stk. 2", "A20200011629", "50", 4⟩, ⟨"Indledning (hjemmel)", "A20200011629", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20200011629", "6", 5⟩, ⟨"Indledning (hjemmel)", "A20200011629", "29", 4⟩, ⟨"Indledning (hjemmel)", "A20200011629", "37", 1⟩, ⟨"Indledning (hjemmel)", "A20200011629", "45", 3⟩, ⟨"Indledning (hjemmel)", "A20200011629", "50", 3⟩]
def expectedExtFaults_A20200011629_0 : List ParaFault := []
theorem ext_verified_A20200011629_0 : checkExtParaRefsTo DkLaw.D.A20200011629.law extRefs_A20200011629_0 = expectedExtFaults_A20200011629_0 := by decide +kernel

def extRefs_A20240005329_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20240005329", "25", 0⟩, ⟨"§ 2, stk. 3", "A20240005329", "27", 0⟩, ⟨"§ 2, stk. 3", "A20240005329", "28", 0⟩]
def expectedExtFaults_A20240005329_0 : List ParaFault := [⟨"§ 2, stk. 3", "A20240005329 § 27", "repealed_para"⟩]
theorem ext_verified_A20240005329_0 : checkExtParaRefsTo DkLaw.D.A20240005329.law extRefs_A20240005329_0 = expectedExtFaults_A20240005329_0 := by decide +kernel

end DkLaw.C.B20140142605
