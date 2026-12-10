import DkLaw.Basic
import DkLaw.D.A20090038430
import DkLaw.D.A20250120029

namespace DkLaw.C.B20150138905
open DkLaw

def extRefs_A20090038430_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20090038430", "16", 0⟩]
def expectedExtFaults_A20090038430_0 : List ParaFault := []
theorem ext_verified_A20090038430_0 : checkExtParaRefsTo DkLaw.D.A20090038430.law extRefs_A20090038430_0 = expectedExtFaults_A20090038430_0 := by decide +kernel

def extRefs_A20250120029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250120029", "10 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "43", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "43", 2⟩, ⟨"Indledning (hjemmel)", "A20250120029", "43", 3⟩, ⟨"Indledning (hjemmel)", "A20250120029", "58", 2⟩, ⟨"Indledning (hjemmel)", "A20250120029", "59", 4⟩]
def expectedExtFaults_A20250120029_0 : List ParaFault := []
theorem ext_verified_A20250120029_0 : checkExtParaRefsTo DkLaw.D.A20250120029.law extRefs_A20250120029_0 = expectedExtFaults_A20250120029_0 := by decide +kernel

end DkLaw.C.B20150138905
