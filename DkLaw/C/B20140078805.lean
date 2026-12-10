import DkLaw.Basic
import DkLaw.D.A20240123029

namespace DkLaw.C.B20140078805
open DkLaw

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"§ 1", "A20240123029", "7", 1⟩, ⟨"§ 4", "A20240123029", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20240123029", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20240123029", "34", 0⟩, ⟨"Indledning (hjemmel)", "A20240123029", "38", 0⟩, ⟨"Indledning (hjemmel)", "A20240123029", "44", 3⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := []
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

end DkLaw.C.B20140078805
