import DkLaw.Basic
import DkLaw.D.A20250057029

namespace DkLaw.C.B20080076305
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250057029", "4", 2⟩, ⟨"§ 44", "A20250057029", "149", 8⟩, ⟨"§ 45", "A20250057029", "149", 14⟩, ⟨"Indledning (hjemmel)", "A20250057029", "85", 2⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

end DkLaw.C.B20080076305
