import DkLaw.Basic
import DkLaw.D.A20250057029

namespace DkLaw.C.B20160055105
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 2", "A20250057029", "57 a", 2⟩, ⟨"§ 2", "A20250057029", "55", 1⟩, ⟨"§ 4, stk. 1", "A20250057029", "57 a", 3⟩, ⟨"§ 8, stk. 1", "A20250057029", "57 a", 4⟩, ⟨"§ 10, stk. 2", "A20250057029", "149", 14⟩, ⟨"Indledning (hjemmel)", "A20250057029", "57 a", 5⟩, ⟨"Indledning (hjemmel)", "A20250057029", "57 a", 6⟩, ⟨"Indledning (hjemmel)", "A20250057029", "149", 10⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

end DkLaw.C.B20160055105
