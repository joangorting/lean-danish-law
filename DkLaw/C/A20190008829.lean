import DkLaw.Basic
import DkLaw.D.A20240142029
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20190008829
open DkLaw

def extRefs_A20240142029_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20240142029", "21", 0⟩]
def expectedExtFaults_A20240142029_0 : List ParaFault := []
theorem ext_verified_A20240142029_0 : checkExtParaRefsTo DkLaw.D.A20240142029.law extRefs_A20240142029_0 = expectedExtFaults_A20240142029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 42, stk. 2", "A20250129429", "299 b", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 43 a", "A20250129829", "368", 4⟩, ⟨"§ 43 a", "A20250129829", "368", 5⟩, ⟨"§ 43 a", "A20250129829", "368", 6⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20190008829
