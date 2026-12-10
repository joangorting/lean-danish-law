import DkLaw.Basic
import DkLaw.D.A20260097029
import DkLaw.D.A20260097629

namespace DkLaw.C.B20210229405
open DkLaw

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 4, stk. 6", "A20260097029", "1 a", 0⟩, ⟨"§ 4, stk. 8", "A20260097029", "1 a", 0⟩, ⟨"§ 5", "A20260097029", "1 a", 0⟩, ⟨"§ 6", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260097629", "16", 0⟩, ⟨"§ 2, stk. 2", "A20260097629", "14 b", 0⟩, ⟨"§ 2, stk. 2", "A20260097629", "14 e", 0⟩, ⟨"§ 4, stk. 1", "A20260097629", "8 c", 2⟩, ⟨"§ 7, stk. 1", "A20260097629", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20260097629", "8 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260097629", "8 c", 3⟩, ⟨"Indledning (hjemmel)", "A20260097629", "9 a", 1⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20210229405
