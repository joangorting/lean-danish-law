import DkLaw.Basic
import DkLaw.D.A20250036429
import DkLaw.D.A20250064929

namespace DkLaw.C.B20140104305
open DkLaw

def extRefs_A20250036429_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250036429", "3", 3⟩, ⟨"§ 4, stk. 1", "A20250036429", "21", 2⟩, ⟨"§ 4, stk. 2", "A20250036429", "21", 4⟩, ⟨"§ 4, stk. 2", "A20250036429", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20250036429", "7 b", 0⟩]
def expectedExtFaults_A20250036429_0 : List ParaFault := []
theorem ext_verified_A20250036429_0 : checkExtParaRefsTo DkLaw.D.A20250036429.law extRefs_A20250036429_0 = expectedExtFaults_A20250036429_0 := by decide +kernel

def extRefs_A20250064929_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250064929", "14", 2⟩]
def expectedExtFaults_A20250064929_0 : List ParaFault := []
theorem ext_verified_A20250064929_0 : checkExtParaRefsTo DkLaw.D.A20250064929.law extRefs_A20250064929_0 = expectedExtFaults_A20250064929_0 := by decide +kernel

end DkLaw.C.B20140104305
