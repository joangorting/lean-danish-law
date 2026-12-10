import DkLaw.Basic
import DkLaw.D.A20180061029

namespace DkLaw.C.B20240056305
open DkLaw

def extRefs_A20180061029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20180061029", "3 a", 1⟩, ⟨"Indledning (hjemmel)", "A20180061029", "3 a", 3⟩]
def expectedExtFaults_A20180061029_0 : List ParaFault := []
theorem ext_verified_A20180061029_0 : checkExtParaRefsTo DkLaw.D.A20180061029.law extRefs_A20180061029_0 = expectedExtFaults_A20180061029_0 := by decide +kernel

end DkLaw.C.B20240056305
