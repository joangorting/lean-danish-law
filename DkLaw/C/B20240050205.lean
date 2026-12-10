import DkLaw.Basic
import DkLaw.D.A20250110529
import DkLaw.D.A20260066729

namespace DkLaw.C.B20240050205
open DkLaw

def extRefs_A20250110529_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250110529", "5 c", 0⟩]
def expectedExtFaults_A20250110529_0 : List ParaFault := []
theorem ext_verified_A20250110529_0 : checkExtParaRefsTo DkLaw.D.A20250110529.law extRefs_A20250110529_0 = expectedExtFaults_A20250110529_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260066729", "15", 0⟩, ⟨"§ 1, stk. 3", "A20260066729", "48", 5⟩, ⟨"§ 1, stk. 3", "A20260066729", "88", 0⟩, ⟨"§ 1, stk. 4", "A20260066729", "15", 0⟩, ⟨"§ 2, stk. 3", "A20260066729", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20260066729", "15", 6⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.B20240050205
