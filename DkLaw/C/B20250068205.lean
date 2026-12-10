import DkLaw.Basic
import DkLaw.D.A20250118229

namespace DkLaw.C.B20250068205
open DkLaw

def extRefs_A20250118229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250118229", "18", 0⟩, ⟨"§ 1, stk. 2", "A20250118229", "18 a", 0⟩, ⟨"§ 1, stk. 3", "A20250118229", "18", 3⟩, ⟨"§ 34, stk. 3", "A20250118229", "18", 3⟩, ⟨"§ 35, stk. 4", "A20250118229", "18", 3⟩, ⟨"§ 35, stk. 5", "A20250118229", "18", 3⟩, ⟨"Indledning (hjemmel)", "A20250118229", "36", 2⟩, ⟨"Indledning (hjemmel)", "A20250118229", "41", 1⟩, ⟨"Indledning (hjemmel)", "A20250118229", "60", 0⟩]
def expectedExtFaults_A20250118229_0 : List ParaFault := []
theorem ext_verified_A20250118229_0 : checkExtParaRefsTo DkLaw.D.A20250118229.law extRefs_A20250118229_0 = expectedExtFaults_A20250118229_0 := by decide +kernel

end DkLaw.C.B20250068205
