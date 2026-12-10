import DkLaw.Basic
import DkLaw.D.A20190042629

namespace DkLaw.C.B19990041005
open DkLaw

def extRefs_A20190042629_0 : List ExtParaRef := [⟨"§ 1", "A20190042629", "5", 2⟩, ⟨"§ 1", "A20190042629", "66", 2⟩]
def expectedExtFaults_A20190042629_0 : List ParaFault := []
theorem ext_verified_A20190042629_0 : checkExtParaRefsTo DkLaw.D.A20190042629.law extRefs_A20190042629_0 = expectedExtFaults_A20190042629_0 := by decide +kernel

end DkLaw.C.B19990041005
