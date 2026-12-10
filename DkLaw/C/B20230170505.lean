import DkLaw.Basic
import DkLaw.D.A20260097029
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230170505
open DkLaw

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 4", "A20260097029", "49", 1⟩, ⟨"§ 5, stk. 1", "A20260097029", "1 a", 0⟩, ⟨"§ 11, stk. 1", "A20260097029", "1 a", 0⟩, ⟨"§ 13, stk. 2", "A20260097029", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260097029", "33 b", 4⟩, ⟨"Indledning (hjemmel)", "A20260097029", "33 c", 8⟩, ⟨"Indledning (hjemmel)", "A20260097029", "33 d", 5⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 9, stk. 5", "A20260097629", "17", 3⟩, ⟨"§ 10", "A20260097629", "9", 0⟩, ⟨"§ 10", "A20260097629", "9 a", 0⟩, ⟨"§ 10", "A20260097629", "10", 0⟩, ⟨"§ 14, stk. 1", "A20260097629", "17 r", 6⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230170505
