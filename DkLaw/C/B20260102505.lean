import DkLaw.Basic
import DkLaw.D.A20240011629
import DkLaw.D.A20250057029

namespace DkLaw.C.B20260102505
open DkLaw

def extRefs_A20240011629_0 : List ExtParaRef := [⟨"§ 2", "A20240011629", "1", 0⟩]
def expectedExtFaults_A20240011629_0 : List ParaFault := []
theorem ext_verified_A20240011629_0 : checkExtParaRefsTo DkLaw.D.A20240011629.law extRefs_A20240011629_0 = expectedExtFaults_A20240011629_0 := by decide +kernel

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250057029", "155", 0⟩, ⟨"§ 1, stk. 3", "A20250057029", "154", 0⟩, ⟨"§ 2", "A20250057029", "60", 0⟩, ⟨"§ 2", "A20250057029", "55", 1⟩, ⟨"§ 19, stk. 4", "A20250057029", "152", 0⟩, ⟨"§ 20, stk. 5", "A20250057029", "152", 0⟩, ⟨"§ 28, stk. 1", "A20250057029", "152", 0⟩, ⟨"§ 29, stk. 3", "A20250057029", "152", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "82", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "89", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "126 b", 2⟩, ⟨"Indledning (hjemmel)", "A20250057029", "126 b", 3⟩, ⟨"Indledning (hjemmel)", "A20250057029", "126 b", 4⟩, ⟨"Indledning (hjemmel)", "A20250057029", "126 c", 2⟩, ⟨"Indledning (hjemmel)", "A20250057029", "149", 10⟩, ⟨"Indledning (hjemmel)", "A20250057029", "151", 1⟩, ⟨"Indledning (hjemmel)", "A20250057029", "152", 2⟩, ⟨"Indledning (hjemmel)", "A20250057029", "152", 4⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153", 1⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153 b", 2⟩, ⟨"Indledning (hjemmel)", "A20250057029", "155", 2⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

end DkLaw.C.B20260102505
