import DkLaw.Basic
import DkLaw.D.A20250057029
import DkLaw.D.A20250129829

namespace DkLaw.C.A20260011929
open DkLaw

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250057029", "126 i", 1⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := [⟨"§ 1, stk. 3", "A20250057029 § 126 i", "missing_para"⟩]
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 6, stk. 5", "A20250129829", "791 c", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20260011929
