import DkLaw.Basic
import DkLaw.D.A20260066729
import DkLaw.D.A20260097629

namespace DkLaw.C.B20260114605
open DkLaw

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260066729", "48", 0⟩, ⟨"§ 1, stk. 1", "A20260066729", "55", 1⟩, ⟨"§ 1, stk. 1", "A20260066729", "58", 0⟩, ⟨"§ 1, stk. 2", "A20260066729", "55", 3⟩, ⟨"§ 2, stk. 1", "A20260066729", "58", 2⟩, ⟨"§ 2, stk. 2", "A20260066729", "58", 3⟩, ⟨"§ 2, stk. 2", "A20260066729", "58", 4⟩, ⟨"§ 2, stk. 2", "A20260066729", "58 b", 2⟩, ⟨"§ 2, stk. 3", "A20260066729", "58 c", 0⟩, ⟨"§ 4, stk. 1", "A20260066729", "58 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260066729", "56", 1⟩, ⟨"Indledning (hjemmel)", "A20260066729", "58 b", 3⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20260097629", "15", 0⟩, ⟨"§ 7", "A20260097629", "28", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20260114605
