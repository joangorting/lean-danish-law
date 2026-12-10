import DkLaw.Basic
import DkLaw.D.A20250140029

namespace DkLaw.C.B20210077205
open DkLaw

def extRefs_A20250140029_0 : List ExtParaRef := [⟨"§ 7", "A20250140029", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20250140029", "10 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250140029", "11", 6⟩]
def expectedExtFaults_A20250140029_0 : List ParaFault := []
theorem ext_verified_A20250140029_0 : checkExtParaRefsTo DkLaw.D.A20250140029.law extRefs_A20250140029_0 = expectedExtFaults_A20250140029_0 := by decide +kernel

end DkLaw.C.B20210077205
