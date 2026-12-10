import DkLaw.Basic
import DkLaw.D.A20250057029
import DkLaw.D.B20180015705

namespace DkLaw.C.B20180015805
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 23, stk. 3", "A20250057029", "149", 14⟩, ⟨"Indledning (hjemmel)", "A20250057029", "40 g", 1⟩, ⟨"Indledning (hjemmel)", "A20250057029", "40 g", 2⟩, ⟨"Indledning (hjemmel)", "A20250057029", "149", 10⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

def extRefs_B20180015705_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "B20180015705", "5", 0⟩, ⟨"§ 5, stk. 1", "B20180015705", "9", 0⟩, ⟨"§ 5, stk. 2", "B20180015705", "9", 6⟩]
def expectedExtFaults_B20180015705_0 : List ParaFault := []
theorem ext_verified_B20180015705_0 : checkExtParaRefsTo DkLaw.D.B20180015705.law extRefs_B20180015705_0 = expectedExtFaults_B20180015705_0 := by decide +kernel

end DkLaw.C.B20180015805
