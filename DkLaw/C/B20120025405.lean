import DkLaw.Basic
import DkLaw.D.A20260080529

namespace DkLaw.C.B20120025405
open DkLaw

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260080529", "109 a", 2⟩, ⟨"§ 3, stk. 2", "A20260080529", "109 a", 3⟩, ⟨"§ 4, stk. 1", "A20260080529", "109 a", 5⟩, ⟨"§ 4, stk. 2", "A20260080529", "109 a", 5⟩, ⟨"§ 4, stk. 3", "A20260080529", "109 a", 9⟩, ⟨"§ 5, stk. 1", "A20260080529", "109 a", 10⟩, ⟨"§ 5, stk. 2", "A20260080529", "109 a", 10⟩, ⟨"§ 6, stk. 2", "A20260080529", "109 a", 3⟩, ⟨"§ 7, stk. 3", "A20260080529", "109", 7⟩, ⟨"§ 7, stk. 3", "A20260080529", "109", 8⟩, ⟨"§ 7, stk. 3", "A20260080529", "109", 9⟩, ⟨"§ 7, stk. 4", "A20260080529", "109", 10⟩, ⟨"§ 7, stk. 4", "A20260080529", "109", 12⟩, ⟨"§ 9", "A20260080529", "109 a", 3⟩, ⟨"§ 9", "A20260080529", "109 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260080529", "109 a", 13⟩, ⟨"Indledning (hjemmel)", "A20260080529", "109 a", 14⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

end DkLaw.C.B20120025405
