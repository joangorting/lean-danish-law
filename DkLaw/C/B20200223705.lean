import DkLaw.Basic
import DkLaw.D.A20260097029

namespace DkLaw.C.B20200223705
open DkLaw

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1", "A20260097029", "26 a", 1⟩, ⟨"§ 1", "A20260097029", "26 a", 2⟩, ⟨"§ 2, stk. 1", "A20260097029", "26 a", 2⟩, ⟨"§ 2, stk. 2", "A20260097029", "26 a", 2⟩, ⟨"§ 3, stk. 1", "A20260097029", "26 a", 2⟩, ⟨"§ 3, stk. 4", "A20260097029", "26 c", 1⟩, ⟨"§ 3, stk. 5", "A20260097029", "26 c", 1⟩, ⟨"§ 6", "A20260097029", "26 a", 2⟩, ⟨"§ 7, stk. 1", "A20260097029", "26 a", 2⟩, ⟨"§ 9, stk. 1", "A20260097029", "26 a", 0⟩, ⟨"§ 9, stk. 3", "A20260097029", "49 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20200223705
