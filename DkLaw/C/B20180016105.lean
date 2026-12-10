import DkLaw.Basic
import DkLaw.D.A20250057029

namespace DkLaw.C.B20180016105
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 13, stk. 4", "A20250057029", "149", 14⟩, ⟨"Indledning (hjemmel)", "A20250057029", "40 g", 1⟩, ⟨"Indledning (hjemmel)", "A20250057029", "40 g", 2⟩, ⟨"Indledning (hjemmel)", "A20250057029", "149", 10⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

end DkLaw.C.B20180016105
