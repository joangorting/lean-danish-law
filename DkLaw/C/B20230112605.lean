import DkLaw.Basic
import DkLaw.D.A20250060429

namespace DkLaw.C.B20230112605
open DkLaw

def extRefs_A20250060429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250060429", "11", 3⟩, ⟨"§ 1, stk. 5", "A20250060429", "11", 3⟩, ⟨"§ 2", "A20250060429", "4 a", 0⟩, ⟨"§ 2", "A20250060429", "1", 1⟩, ⟨"§ 4, stk. 1", "A20250060429", "3", 1⟩, ⟨"§ 4, stk. 1", "A20250060429", "4 a", 0⟩, ⟨"§ 4, stk. 2", "A20250060429", "5", 0⟩, ⟨"§ 11, stk. 1", "A20250060429", "22", 0⟩, ⟨"§ 11, stk. 1", "A20250060429", "23", 0⟩, ⟨"§ 11, stk. 2", "A20250060429", "22", 0⟩, ⟨"§ 11, stk. 6", "A20250060429", "22", 8⟩, ⟨"§ 12, stk. 1", "A20250060429", "25", 3⟩, ⟨"Indledning (hjemmel)", "A20250060429", "24", 1⟩, ⟨"Indledning (hjemmel)", "A20250060429", "25", 2⟩]
def expectedExtFaults_A20250060429_0 : List ParaFault := []
theorem ext_verified_A20250060429_0 : checkExtParaRefsTo DkLaw.D.A20250060429.law extRefs_A20250060429_0 = expectedExtFaults_A20250060429_0 := by decide +kernel

end DkLaw.C.B20230112605
