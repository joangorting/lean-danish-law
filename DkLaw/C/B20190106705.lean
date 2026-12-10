import DkLaw.Basic
import DkLaw.D.A20190028029

namespace DkLaw.C.B20190106705
open DkLaw

def extRefs_A20190028029_0 : List ExtParaRef := [⟨"§ 1", "A20190028029", "8", 0⟩, ⟨"§ 1", "A20190028029", "14", 0⟩, ⟨"§ 1", "A20190028029", "17", 0⟩]
def expectedExtFaults_A20190028029_0 : List ParaFault := []
theorem ext_verified_A20190028029_0 : checkExtParaRefsTo DkLaw.D.A20190028029.law extRefs_A20190028029_0 = expectedExtFaults_A20190028029_0 := by decide +kernel

end DkLaw.C.B20190106705
