import DkLaw.Basic
import DkLaw.D.A20250026529

namespace DkLaw.C.B20200227805
open DkLaw

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 1", "A20250026529", "21", 1⟩, ⟨"§ 2", "A20250026529", "21", 1⟩, ⟨"§ 2", "A20250026529", "2", 1⟩, ⟨"§ 2", "A20250026529", "2", 5⟩, ⟨"§ 3, stk. 1", "A20250026529", "21", 1⟩, ⟨"§ 5, stk. 1", "A20250026529", "21", 0⟩, ⟨"§ 5, stk. 3", "A20250026529", "21", 1⟩, ⟨"§ 10", "A20250026529", "21", 1⟩, ⟨"§ 10", "A20250026529", "21", 6⟩, ⟨"§ 11", "A20250026529", "21", 1⟩, ⟨"§ 12, stk. 1", "A20250026529", "21", 1⟩, ⟨"§ 12, stk. 4", "A20250026529", "21", 1⟩, ⟨"§ 12, stk. 5", "A20250026529", "21", 1⟩, ⟨"Indledning (hjemmel)", "A20250026529", "21", 7⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

end DkLaw.C.B20200227805
