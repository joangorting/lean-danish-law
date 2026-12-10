import DkLaw.Basic
import DkLaw.D.A20060022529
import DkLaw.D.A20250129429

namespace DkLaw.C.B20170006705
open DkLaw

def extRefs_A20060022529_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20060022529", "4", 0⟩, ⟨"§ 5, stk. 2", "A20060022529", "23", 2⟩, ⟨"§ 7, stk. 2", "A20060022529", "4", 0⟩, ⟨"§ 7, stk. 3", "A20060022529", "4", 0⟩, ⟨"§ 10, stk. 2", "A20060022529", "4", 0⟩, ⟨"§ 12", "A20060022529", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20060022529", "4 b", 1⟩, ⟨"Indledning (hjemmel)", "A20060022529", "21", 0⟩, ⟨"Indledning (hjemmel)", "A20060022529", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20060022529", "24 a", 2⟩]
def expectedExtFaults_A20060022529_0 : List ParaFault := []
theorem ext_verified_A20060022529_0 : checkExtParaRefsTo DkLaw.D.A20060022529.law extRefs_A20060022529_0 = expectedExtFaults_A20060022529_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250129429", "68", 0⟩, ⟨"§ 7, stk. 1", "A20250129429", "70", 0⟩, ⟨"§ 8", "A20250129429", "68", 0⟩, ⟨"§ 8", "A20250129429", "70", 0⟩, ⟨"§ 12", "A20250129429", "68", 0⟩, ⟨"§ 12", "A20250129429", "70", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20170006705
