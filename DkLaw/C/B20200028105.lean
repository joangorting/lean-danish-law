import DkLaw.Basic
import DkLaw.D.A20260064429
import DkLaw.D.A20260097629

namespace DkLaw.C.B20200028105
open DkLaw

def extRefs_A20260064429_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260064429", "61", 1⟩, ⟨"§ 2, stk. 1", "A20260064429", "63", 0⟩, ⟨"§ 2, stk. 2", "A20260064429", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20260064429", "61", 1⟩]
def expectedExtFaults_A20260064429_0 : List ParaFault := []
theorem ext_verified_A20260064429_0 : checkExtParaRefsTo DkLaw.D.A20260064429.law extRefs_A20260064429_0 = expectedExtFaults_A20260064429_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 8", "A20260097629", "28", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20200028105
