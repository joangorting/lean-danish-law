import DkLaw.Basic
import DkLaw.D.A20250057029

namespace DkLaw.C.B20260122305
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 2", "A20250057029", "130", 1⟩, ⟨"§ 4, stk. 1", "A20250057029", "149", 3⟩, ⟨"§ 4, stk. 2", "A20250057029", "149", 10⟩, ⟨"§ 4, stk. 3", "A20250057029", "149", 14⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

end DkLaw.C.B20260122305
