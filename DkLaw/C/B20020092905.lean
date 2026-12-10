import DkLaw.Basic
import DkLaw.D.A20260044029

namespace DkLaw.C.B20020092905
open DkLaw

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260044029", "4", 1⟩, ⟨"§ 2, stk. 1", "A20260044029", "26", 0⟩, ⟨"§ 2, stk. 6", "A20260044029", "26", 4⟩, ⟨"§ 5, stk. 3", "A20260044029", "4", 2⟩, ⟨"§ 6, stk. 7", "A20260044029", "26", 4⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

end DkLaw.C.B20020092905
