import DkLaw.Basic
import DkLaw.D.A20260066729
import DkLaw.D.A20260097629

namespace DkLaw.C.B20200172805
open DkLaw

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260066729", "58 a", 1⟩, ⟨"§ 1, stk. 2", "A20260066729", "58 a", 1⟩, ⟨"§ 1, stk. 2", "A20260066729", "58 a", 2⟩, ⟨"§ 2", "A20260066729", "45", 0⟩, ⟨"Indledning (hjemmel)", "A20260066729", "58 a", 2⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 2", "A20260097629", "28", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20200172805
