import DkLaw.Basic
import DkLaw.D.A20240104029

namespace DkLaw.C.B20230049505
open DkLaw

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 1", "A20240104029", "4", 1⟩, ⟨"§ 2", "A20240104029", "5", 0⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

end DkLaw.C.B20230049505
