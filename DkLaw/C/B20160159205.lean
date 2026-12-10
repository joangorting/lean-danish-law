import DkLaw.Basic
import DkLaw.D.A20250026529
import DkLaw.D.A20260054429

namespace DkLaw.C.B20160159205
open DkLaw

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 1", "A20250026529", "2", 1⟩, ⟨"§ 5", "A20250026529", "2", 1⟩, ⟨"§ 5", "A20250026529", "2", 0⟩, ⟨"§ 6, stk. 1", "A20250026529", "19", 1⟩, ⟨"§ 6, stk. 3", "A20250026529", "18", 0⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 2", "A20260054429", "2", 4⟩, ⟨"§ 4", "A20260054429", "37", 0⟩, ⟨"§ 5", "A20260054429", "37 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "2", 4⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20160159205
