import DkLaw.Basic
import DkLaw.D.A20250057029
import DkLaw.D.A20260011829

namespace DkLaw.C.B19850032105
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20250057029", "135", 0⟩, ⟨"§ 11, stk. 1", "A20250057029", "135", 0⟩, ⟨"§ 11, stk. 1", "A20250057029", "136", 0⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20260011829", "72", 2⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := [⟨"§ 7, stk. 1", "A20260011829 § 72", "repealed_para"⟩]
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B19850032105
