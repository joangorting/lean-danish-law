import DkLaw.Basic
import DkLaw.D.A20240046029

namespace DkLaw.C.B20130021605
open DkLaw

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240046029", "48 e", 5⟩, ⟨"§ 1, stk. 2", "A20240046029", "48 e", 0⟩, ⟨"§ 4, stk. 2", "A20240046029", "48 e", 0⟩, ⟨"Indledning (hjemmel)", "A20240046029", "48 e", 7⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

end DkLaw.C.B20130021605
