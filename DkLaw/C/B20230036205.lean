import DkLaw.Basic
import DkLaw.D.A20250057029

namespace DkLaw.C.B20230036205
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 42, stk. 1", "A20250057029", "60", 3⟩, ⟨"Indledning (hjemmel)", "A20250057029", "52", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "60", 1⟩, ⟨"Indledning (hjemmel)", "A20250057029", "70", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "70 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250057029", "70 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250057029", "70 a", 3⟩, ⟨"Indledning (hjemmel)", "A20250057029", "70 a", 4⟩, ⟨"Indledning (hjemmel)", "A20250057029", "70 a", 5⟩, ⟨"Indledning (hjemmel)", "A20250057029", "70 b", 5⟩, ⟨"Indledning (hjemmel)", "A20250057029", "70 b", 6⟩, ⟨"Indledning (hjemmel)", "A20250057029", "149", 10⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153", 0⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

end DkLaw.C.B20230036205
