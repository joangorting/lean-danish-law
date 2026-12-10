import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20250057029
import DkLaw.D.A20250063229

namespace DkLaw.C.B20260121805
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 9", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 2", "A20250057029", "148", 1⟩, ⟨"§ 2", "A20250057029", "148", 2⟩, ⟨"§ 7, stk. 1", "A20250057029", "148", 4⟩, ⟨"§ 7, stk. 2", "A20250057029", "148", 1⟩, ⟨"Indledning (hjemmel)", "A20250057029", "148", 4⟩, ⟨"Indledning (hjemmel)", "A20250057029", "148", 5⟩, ⟨"Indledning (hjemmel)", "A20250057029", "148", 7⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

def extRefs_A20250063229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250063229", "31", 0⟩]
def expectedExtFaults_A20250063229_0 : List ParaFault := []
theorem ext_verified_A20250063229_0 : checkExtParaRefsTo DkLaw.D.A20250063229.law extRefs_A20250063229_0 = expectedExtFaults_A20250063229_0 := by decide +kernel

end DkLaw.C.B20260121805
