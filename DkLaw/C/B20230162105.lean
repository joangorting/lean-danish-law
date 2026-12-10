import DkLaw.Basic
import DkLaw.D.A20250105429
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230162105
open DkLaw

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "A20250105429", "3", 1⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260097629", "15", 1⟩, ⟨"§ 2, stk. 2", "A20260097629", "15", 2⟩, ⟨"§ 4, stk. 2", "A20260097629", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20260097629", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20260097629", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20260097629", "15", 5⟩, ⟨"Indledning (hjemmel)", "A20260097629", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20260097629", "34", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230162105
