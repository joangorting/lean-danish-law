import DkLaw.Basic
import DkLaw.D.A20260080529

namespace DkLaw.C.B20240015905
open DkLaw

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 1", "A20260080529", "2", 1⟩, ⟨"§ 1", "A20260080529", "2", 4⟩, ⟨"§ 3, stk. 1", "A20260080529", "2", 1⟩, ⟨"§ 4, stk. 1", "A20260080529", "2", 4⟩, ⟨"§ 4, stk. 1", "A20260080529", "2", 1⟩, ⟨"§ 12, stk. 1", "A20260080529", "2", 1⟩, ⟨"§ 15, stk. 1", "A20260080529", "2", 1⟩, ⟨"§ 16, stk. 2", "A20260080529", "18", 6⟩, ⟨"§ 16, stk. 4", "A20260080529", "2", 1⟩, ⟨"§ 16, stk. 4", "A20260080529", "2", 2⟩, ⟨"§ 16, stk. 4", "A20260080529", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20260080529", "16", 4⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

end DkLaw.C.B20240015905
