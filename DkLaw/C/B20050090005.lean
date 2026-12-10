import DkLaw.Basic
import DkLaw.D.A20250020729
import DkLaw.D.A20260098429

namespace DkLaw.C.B20050090005
open DkLaw

def extRefs_A20250020729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250020729", "4", 4⟩, ⟨"§ 1, stk. 1", "A20250020729", "9", 1⟩, ⟨"§ 4, stk. 1", "A20250020729", "4", 7⟩, ⟨"§ 4, stk. 1", "A20250020729", "9", 1⟩, ⟨"§ 4, stk. 1", "A20250020729", "4", 8⟩, ⟨"§ 5", "A20250020729", "4", 5⟩, ⟨"§ 5", "A20250020729", "4", 6⟩, ⟨"§ 5", "A20250020729", "9", 1⟩, ⟨"§ 5", "A20250020729", "4", 8⟩, ⟨"§ 6, stk. 1", "A20250020729", "15", 2⟩, ⟨"§ 6, stk. 1", "A20250020729", "15", 3⟩]
def expectedExtFaults_A20250020729_0 : List ParaFault := []
theorem ext_verified_A20250020729_0 : checkExtParaRefsTo DkLaw.D.A20250020729.law extRefs_A20250020729_0 = expectedExtFaults_A20250020729_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 3", "A20260098429", "3", 3⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.B20050090005
