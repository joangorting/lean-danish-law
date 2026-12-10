import DkLaw.Basic
import DkLaw.D.A20250057029

namespace DkLaw.C.B19970030105
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20250057029", "149", 6⟩, ⟨"§ 8, stk. 2", "A20250057029", "149", 0⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

end DkLaw.C.B19970030105
