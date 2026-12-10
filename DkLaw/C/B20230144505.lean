import DkLaw.Basic
import DkLaw.D.A20200005329
import DkLaw.D.A20250105429
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230144505
open DkLaw

def extRefs_A20200005329_0 : List ExtParaRef := [⟨"§ 2", "A20200005329", "18", 0⟩, ⟨"§ 2", "A20200005329", "13", 0⟩, ⟨"§ 5, stk. 1", "A20200005329", "18", 0⟩, ⟨"§ 6, stk. 3", "A20200005329", "18", 0⟩, ⟨"§ 7, stk. 1", "A20200005329", "13", 8⟩, ⟨"§ 7, stk. 2", "A20200005329", "18", 0⟩, ⟨"§ 9, stk. 1", "A20200005329", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20200005329", "18 a", 0⟩]
def expectedExtFaults_A20200005329_0 : List ParaFault := []
theorem ext_verified_A20200005329_0 : checkExtParaRefsTo DkLaw.D.A20200005329.law extRefs_A20200005329_0 = expectedExtFaults_A20200005329_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250105429", "3", 1⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 1", "A20260097629", "17 s", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230144505
