import DkLaw.Basic
import DkLaw.D.A20250057029

namespace DkLaw.C.B20080994905
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250057029", "32", 2⟩, ⟨"Indledning (hjemmel)", "A20250057029", "34", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "82", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "82 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "149", 10⟩, ⟨"Indledning (hjemmel)", "A20250057029", "151", 1⟩, ⟨"Indledning (hjemmel)", "A20250057029", "152", 2⟩, ⟨"Indledning (hjemmel)", "A20250057029", "152", 3⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "25", 0⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

end DkLaw.C.B20080994905
