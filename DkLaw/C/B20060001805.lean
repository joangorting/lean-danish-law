import DkLaw.Basic
import DkLaw.D.A20250057029
import DkLaw.D.B19970034005

namespace DkLaw.C.B20060001805
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 3", "A20250057029", "40 h", 0⟩, ⟨"§ 23, stk. 2", "A20250057029", "149", 10⟩, ⟨"§ 23, stk. 4", "A20250057029", "149", 14⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

def extRefs_B19970034005_0 : List ExtParaRef := [⟨"§ 21, stk. 1", "B19970034005", "6", 0⟩]
def expectedExtFaults_B19970034005_0 : List ParaFault := []
theorem ext_verified_B19970034005_0 : checkExtParaRefsTo DkLaw.D.B19970034005.law extRefs_B19970034005_0 = expectedExtFaults_B19970034005_0 := by decide +kernel

end DkLaw.C.B20060001805
