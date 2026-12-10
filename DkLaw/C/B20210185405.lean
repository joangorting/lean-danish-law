import DkLaw.Basic
import DkLaw.D.A20250057029

namespace DkLaw.C.B20210185405
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 15", "A20250057029", "74", 0⟩, ⟨"§ 16", "A20250057029", "136", 0⟩, ⟨"§ 36, stk. 2", "A20250057029", "149", 8⟩, ⟨"§ 36, stk. 2", "A20250057029", "23", 0⟩, ⟨"§ 36, stk. 2", "A20250057029", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "74", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "82", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "131", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "149", 10⟩, ⟨"Indledning (hjemmel)", "A20250057029", "152 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153", 1⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

end DkLaw.C.B20210185405
