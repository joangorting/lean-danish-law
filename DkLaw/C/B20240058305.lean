import DkLaw.Basic
import DkLaw.D.A20240006029

namespace DkLaw.C.B20240058305
open DkLaw

def extRefs_A20240006029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006029", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20240006029", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20240006029", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20240006029", "1 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240006029", "1 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240006029", "6", 2⟩]
def expectedExtFaults_A20240006029_0 : List ParaFault := []
theorem ext_verified_A20240006029_0 : checkExtParaRefsTo DkLaw.D.A20240006029.law extRefs_A20240006029_0 = expectedExtFaults_A20240006029_0 := by decide +kernel

end DkLaw.C.B20240058305
