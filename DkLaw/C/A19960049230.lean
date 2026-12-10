import DkLaw.Basic
import DkLaw.D.A20240046029
import DkLaw.D.A20250020729
import DkLaw.D.A20260098429

namespace DkLaw.C.A19960049230
open DkLaw

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20240046029", "1", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250020729_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20250020729", "1", 0⟩]
def expectedExtFaults_A20250020729_0 : List ParaFault := []
theorem ext_verified_A20250020729_0 : checkExtParaRefsTo DkLaw.D.A20250020729.law extRefs_A20250020729_0 = expectedExtFaults_A20250020729_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20260098429", "1", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A19960049230
