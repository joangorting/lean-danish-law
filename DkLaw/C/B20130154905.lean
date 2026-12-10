import DkLaw.Basic
import DkLaw.D.A20250057029

namespace DkLaw.C.B20130154905
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20250057029", "149", 7⟩, ⟨"§ 4, stk. 3", "A20250057029", "149", 14⟩, ⟨"Indledning (hjemmel)", "A20250057029", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "149", 10⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

end DkLaw.C.B20130154905
