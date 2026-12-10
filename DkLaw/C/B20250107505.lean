import DkLaw.Basic
import DkLaw.D.A20250025830

namespace DkLaw.C.B20250107505
open DkLaw

def extRefs_A20250025830_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250025830", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20250025830", "26", 2⟩, ⟨"Indledning (hjemmel)", "A20250025830", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20250025830", "32", 1⟩, ⟨"Indledning (hjemmel)", "A20250025830", "34", 0⟩]
def expectedExtFaults_A20250025830_0 : List ParaFault := []
theorem ext_verified_A20250025830_0 : checkExtParaRefsTo DkLaw.D.A20250025830.law extRefs_A20250025830_0 = expectedExtFaults_A20250025830_0 := by decide +kernel

end DkLaw.C.B20250107505
