import DkLaw.Basic
import DkLaw.D.A20260066729
import DkLaw.D.A20260097629

namespace DkLaw.C.B20070127105
open DkLaw

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260066729", "48", 2⟩, ⟨"§ 3", "A20260066729", "58 a", 1⟩, ⟨"§ 3", "A20260066729", "58 a", 2⟩, ⟨"§ 5", "A20260066729", "58", 2⟩, ⟨"§ 9", "A20260066729", "55", 3⟩, ⟨"§ 12, stk. 2", "A20260066729", "85", 4⟩, ⟨"Indledning (hjemmel)", "A20260066729", "56", 1⟩, ⟨"Indledning (hjemmel)", "A20260066729", "48", 2⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 11", "A20260097629", "28", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20070127105
