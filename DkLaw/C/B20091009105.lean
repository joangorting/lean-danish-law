import DkLaw.Basic
import DkLaw.D.A20250057029

namespace DkLaw.C.B20091009105
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250057029", "32", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "75", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "78", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "82", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153", 0⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

end DkLaw.C.B20091009105
