import DkLaw.Basic
import DkLaw.D.A20210258029

namespace DkLaw.C.B20260091405
open DkLaw

def extRefs_A20210258029_0 : List ExtParaRef := [⟨"§ 1", "A20210258029", "12", 1⟩, ⟨"§ 2, stk. 2", "A20210258029", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20210258029", "12", 5⟩]
def expectedExtFaults_A20210258029_0 : List ParaFault := []
theorem ext_verified_A20210258029_0 : checkExtParaRefsTo DkLaw.D.A20210258029.law extRefs_A20210258029_0 = expectedExtFaults_A20210258029_0 := by decide +kernel

end DkLaw.C.B20260091405
