import DkLaw.Basic
import DkLaw.D.A20250125029

namespace DkLaw.C.B20120134005
open DkLaw

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 1", "A20250125029", "2", 1⟩, ⟨"§ 6, stk. 1", "A20250125029", "14", 5⟩, ⟨"Indledning (hjemmel)", "A20250125029", "2", 3⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

end DkLaw.C.B20120134005
