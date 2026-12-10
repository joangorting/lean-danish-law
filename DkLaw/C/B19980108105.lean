import DkLaw.Basic
import DkLaw.D.A19990015029

namespace DkLaw.C.B19980108105
open DkLaw

def extRefs_A19990015029_0 : List ExtParaRef := [⟨"§ 3", "A19990015029", "10", 1⟩]
def expectedExtFaults_A19990015029_0 : List ParaFault := []
theorem ext_verified_A19990015029_0 : checkExtParaRefsTo DkLaw.D.A19990015029.law extRefs_A19990015029_0 = expectedExtFaults_A19990015029_0 := by decide +kernel

end DkLaw.C.B19980108105
