import DkLaw.Basic
import DkLaw.D.A20240104029
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20220002929
open DkLaw

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 36, stk. 3", "A20240104029", "16 a", 2⟩, ⟨"§ 37, stk. 2", "A20240104029", "30", 4⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := [⟨"§ 37, stk. 2", "A20240104029 § 30", "missing_para"⟩]
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 73, stk. 2", "A20250129429", "289", 0⟩, ⟨"§ 73, stk. 4", "A20250129429", "289", 0⟩, ⟨"§ 75", "A20250129429", "289", 0⟩, ⟨"§ 75", "A20250129429", "73", 0⟩, ⟨"§ 76, stk. 2", "A20250129429", "289", 0⟩, ⟨"§ 77, stk. 2", "A20250129429", "93", 2⟩, ⟨"§ 78", "A20250129429", "289", 0⟩, ⟨"§ 83, stk. 5", "A20250129429", "76", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 80, stk. 3", "A20250129829", "895", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20220002929
