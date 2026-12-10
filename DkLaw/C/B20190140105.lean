import DkLaw.Basic
import DkLaw.D.A20260097029
import DkLaw.D.A20260097629

namespace DkLaw.C.B20190140105
open DkLaw

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 9", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260097629", "11", 0⟩, ⟨"§ 3, stk. 1", "A20260097629", "13", 0⟩, ⟨"§ 3, stk. 1", "A20260097629", "14 a", 0⟩, ⟨"§ 3, stk. 2", "A20260097629", "12", 0⟩, ⟨"§ 4, stk. 1", "A20260097629", "14 b", 0⟩, ⟨"§ 4, stk. 1", "A20260097629", "14 b", 5⟩, ⟨"§ 4, stk. 2", "A20260097629", "14 e", 0⟩, ⟨"§ 4, stk. 2", "A20260097629", "14 e", 4⟩, ⟨"§ 4, stk. 3", "A20260097629", "17 s", 6⟩, ⟨"§ 7, stk. 1", "A20260097629", "15", 0⟩, ⟨"§ 7, stk. 2", "A20260097629", "15", 0⟩, ⟨"§ 7, stk. 3", "A20260097629", "15", 0⟩, ⟨"§ 8, stk. 1", "A20260097629", "14 b", 0⟩, ⟨"§ 8, stk. 3", "A20260097629", "14 b", 3⟩, ⟨"§ 9", "A20260097629", "14 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260097629", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20260097629", "14 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260097629", "14 g", 2⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := [⟨"§ 4, stk. 1", "A20260097629 § 14 b, stk. 5", "stk_out_of_range"⟩, ⟨"§ 4, stk. 2", "A20260097629 § 14 e, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20190140105
