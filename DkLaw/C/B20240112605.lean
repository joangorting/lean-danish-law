import DkLaw.Basic
import DkLaw.D.A20250057029
import DkLaw.D.A20250063229

namespace DkLaw.C.B20240112605
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20250057029", "3", 2⟩, ⟨"§ 3, stk. 2", "A20250057029", "153 a", 2⟩, ⟨"§ 5, stk. 2", "A20250057029", "40 g", 0⟩, ⟨"§ 5, stk. 2", "A20250057029", "50", 9⟩, ⟨"§ 5, stk. 2", "A20250057029", "70", 0⟩, ⟨"§ 5, stk. 2", "A20250057029", "70 a", 1⟩, ⟨"§ 5, stk. 2", "A20250057029", "70 a", 2⟩, ⟨"§ 5, stk. 2", "A20250057029", "70 a", 3⟩, ⟨"§ 5, stk. 2", "A20250057029", "70 a", 4⟩, ⟨"§ 5, stk. 2", "A20250057029", "70 a", 5⟩, ⟨"§ 5, stk. 2", "A20250057029", "70 b", 4⟩, ⟨"§ 5, stk. 2", "A20250057029", "70 b", 5⟩, ⟨"§ 5, stk. 2", "A20250057029", "76", 0⟩, ⟨"§ 5, stk. 2", "A20250057029", "85", 1⟩, ⟨"§ 5, stk. 2", "A20250057029", "85", 2⟩, ⟨"§ 5, stk. 2", "A20250057029", "85", 4⟩, ⟨"§ 5, stk. 2", "A20250057029", "130", 0⟩, ⟨"§ 5, stk. 2", "A20250057029", "130 a", 0⟩, ⟨"§ 5, stk. 2", "A20250057029", "131", 0⟩, ⟨"§ 5, stk. 7", "A20250057029", "3", 1⟩, ⟨"§ 5, stk. 8", "A20250057029", "3", 1⟩, ⟨"§ 6, stk. 3", "A20250057029", "70 a", 8⟩, ⟨"Indledning (hjemmel)", "A20250057029", "152", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "152 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153", 2⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153 a", 3⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153 a", 4⟩, ⟨"Indledning (hjemmel)", "A20250057029", "153 a", 5⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := [⟨"§ 6, stk. 3", "A20250057029 § 70 a, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

def extRefs_A20250063229_0 : List ExtParaRef := [⟨"§ 4", "A20250063229", "31", 0⟩]
def expectedExtFaults_A20250063229_0 : List ParaFault := []
theorem ext_verified_A20250063229_0 : checkExtParaRefsTo DkLaw.D.A20250063229.law extRefs_A20250063229_0 = expectedExtFaults_A20250063229_0 := by decide +kernel

end DkLaw.C.B20240112605
