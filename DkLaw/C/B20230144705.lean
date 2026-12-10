import DkLaw.Basic
import DkLaw.D.A20250105429
import DkLaw.D.A20250122129
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230144705
open DkLaw

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250105429", "3", 1⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 2", "A20250122129", "67 a", 0⟩, ⟨"§ 2", "A20250122129", "65", 3⟩, ⟨"§ 5, stk. 1", "A20250122129", "67 a", 0⟩, ⟨"§ 6, stk. 3", "A20250122129", "67 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250122129", "67 b", 0⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 1", "A20260097629", "17 s", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230144705
