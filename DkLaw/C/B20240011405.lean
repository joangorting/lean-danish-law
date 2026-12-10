import DkLaw.Basic
import DkLaw.D.A20250057029

namespace DkLaw.C.B20240011405
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 2", "A20250057029", "60", 0⟩, ⟨"§ 2", "A20250057029", "55", 1⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

end DkLaw.C.B20240011405
