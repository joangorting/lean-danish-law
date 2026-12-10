import DkLaw.Basic
import DkLaw.D.A20020071029

namespace DkLaw.C.B19800010805
open DkLaw

def extRefs_A20020071029_0 : List ExtParaRef := [⟨"§ 2", "A20020071029", "2", 1⟩]
def expectedExtFaults_A20020071029_0 : List ParaFault := []
theorem ext_verified_A20020071029_0 : checkExtParaRefsTo DkLaw.D.A20020071029.law extRefs_A20020071029_0 = expectedExtFaults_A20020071029_0 := by decide +kernel

end DkLaw.C.B19800010805
