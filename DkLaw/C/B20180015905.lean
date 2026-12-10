import DkLaw.Basic
import DkLaw.D.A20250057029
import DkLaw.D.B20180015805

namespace DkLaw.C.B20180015905
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 31, stk. 3", "A20250057029", "149", 14⟩, ⟨"Indledning (hjemmel)", "A20250057029", "40 g", 1⟩, ⟨"Indledning (hjemmel)", "A20250057029", "40 g", 2⟩, ⟨"Indledning (hjemmel)", "A20250057029", "149", 10⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

def extRefs_B20180015805_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "B20180015805", "20", 0⟩]
def expectedExtFaults_B20180015805_0 : List ParaFault := []
theorem ext_verified_B20180015805_0 : checkExtParaRefsTo DkLaw.D.B20180015805.law extRefs_B20180015805_0 = expectedExtFaults_B20180015805_0 := by decide +kernel

end DkLaw.C.B20180015905
