import DkLaw.Basic
import DkLaw.D.A20250105429
import DkLaw.D.A20260020629
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230145505
open DkLaw

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250105429", "3", 1⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 2", "A20260020629", "47 a", 0⟩, ⟨"§ 2", "A20260020629", "44", 3⟩, ⟨"§ 6, stk. 3", "A20260020629", "47 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260020629", "47 b", 0⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 1", "A20260097629", "17 s", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230145505
