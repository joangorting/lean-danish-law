import DkLaw.Basic
import DkLaw.D.A20250057029

namespace DkLaw.C.B20070133905
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 30, stk. 2", "A20250057029", "149", 7⟩, ⟨"§ 31", "A20250057029", "149", 14⟩, ⟨"Indledning (hjemmel)", "A20250057029", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "52", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "70", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "70 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "70 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "70 c", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "149", 10⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153", 0⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

end DkLaw.C.B20070133905
