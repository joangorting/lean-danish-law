import DkLaw.Basic
import DkLaw.D.A20250118229

namespace DkLaw.C.B20180007205
open DkLaw

def extRefs_A20250118229_0 : List ExtParaRef := [⟨"§ 1", "A20250118229", "11", 0⟩, ⟨"§ 3, stk. 1", "A20250118229", "43 a", 1⟩, ⟨"§ 3, stk. 1", "A20250118229", "43 a", 3⟩, ⟨"§ 3, stk. 2", "A20250118229", "43 a", 1⟩, ⟨"§ 4, stk. 2", "A20250118229", "43 a", 3⟩, ⟨"Indledning (hjemmel)", "A20250118229", "43 a", 5⟩, ⟨"Indledning (hjemmel)", "A20250118229", "43 a", 6⟩, ⟨"Indledning (hjemmel)", "A20250118229", "60", 0⟩]
def expectedExtFaults_A20250118229_0 : List ParaFault := []
theorem ext_verified_A20250118229_0 : checkExtParaRefsTo DkLaw.D.A20250118229.law extRefs_A20250118229_0 = expectedExtFaults_A20250118229_0 := by decide +kernel

end DkLaw.C.B20180007205
