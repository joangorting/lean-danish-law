import DkLaw.Basic
import DkLaw.D.A20210006329
import DkLaw.D.A20260046529
import DkLaw.D.A20260054429

namespace DkLaw.C.B20190022905
open DkLaw

def extRefs_A20210006329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20210006329", "15", 1⟩, ⟨"§ 1, stk. 1", "A20210006329", "15", 2⟩, ⟨"§ 1, stk. 1", "A20210006329", "15", 6⟩, ⟨"Indledning (hjemmel)", "A20210006329", "15", 4⟩]
def expectedExtFaults_A20210006329_0 : List ParaFault := []
theorem ext_verified_A20210006329_0 : checkExtParaRefsTo DkLaw.D.A20210006329.law extRefs_A20210006329_0 = expectedExtFaults_A20210006329_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260046529", "23 l", 3⟩, ⟨"§ 2, stk. 3", "A20260046529", "23 l", 9⟩, ⟨"§ 2, stk. 4", "A20260046529", "23 l", 9⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260054429", "37", 3⟩, ⟨"§ 2, stk. 2", "A20260054429", "37", 6⟩, ⟨"§ 2, stk. 2", "A20260054429", "23", 0⟩, ⟨"§ 2, stk. 3", "A20260054429", "37", 9⟩, ⟨"§ 2, stk. 4", "A20260054429", "37", 9⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20190022905
