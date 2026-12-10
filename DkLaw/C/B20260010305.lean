import DkLaw.Basic
import DkLaw.D.A20250026529

namespace DkLaw.C.B20260010305
open DkLaw

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250026529", "2", 6⟩, ⟨"§ 1, stk. 2", "A20250026529", "2", 1⟩, ⟨"§ 2, stk. 1", "A20250026529", "4", 2⟩, ⟨"§ 3, stk. 1", "A20250026529", "2", 6⟩, ⟨"§ 3, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 3, stk. 1", "A20250026529", "3 d", 2⟩, ⟨"§ 3, stk. 1", "A20250026529", "3 d", 3⟩, ⟨"§ 3, stk. 2", "A20250026529", "2", 6⟩, ⟨"Indledning (hjemmel)", "A20250026529", "2", 7⟩, ⟨"Indledning (hjemmel)", "A20250026529", "11 a", 5⟩, ⟨"Indledning (hjemmel)", "A20250026529", "11 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250026529", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20250026529", "22 c", 1⟩, ⟨"Indledning (hjemmel)", "A20250026529", "30", 2⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

end DkLaw.C.B20260010305
