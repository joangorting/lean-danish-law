import DkLaw.Basic
import DkLaw.D.A20250057029

namespace DkLaw.C.B20000038705
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 1", "A20250057029", "75", 1⟩, ⟨"§ 1", "A20250057029", "75", 2⟩, ⟨"§ 5", "A20250057029", "2", 0⟩, ⟨"§ 7, stk. 1", "A20250057029", "149", 4⟩, ⟨"§ 7, stk. 1", "A20250057029", "75", 0⟩, ⟨"§ 7, stk. 3", "A20250057029", "149", 3⟩, ⟨"§ 7, stk. 3", "A20250057029", "32", 0⟩, ⟨"§ 7, stk. 4", "A20250057029", "149", 8⟩, ⟨"§ 7, stk. 4", "A20250057029", "82", 0⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

end DkLaw.C.B20000038705
