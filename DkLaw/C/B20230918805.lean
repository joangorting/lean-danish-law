import DkLaw.Basic
import DkLaw.D.A20250057029

namespace DkLaw.C.B20230918805
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250057029", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "71", 1⟩, ⟨"Indledning (hjemmel)", "A20250057029", "71", 3⟩, ⟨"Indledning (hjemmel)", "A20250057029", "149", 10⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153 a", 1⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

end DkLaw.C.B20230918805
