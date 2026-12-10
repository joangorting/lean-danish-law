import DkLaw.Basic
import DkLaw.D.A20240092729
import DkLaw.D.A20250003229

namespace DkLaw.C.B20250144905
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250003229", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 4⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

end DkLaw.C.B20250144905
