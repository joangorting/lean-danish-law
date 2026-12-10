import DkLaw.Basic
import DkLaw.D.A20240142029
import DkLaw.D.A20260043229

namespace DkLaw.C.A20250153729
open DkLaw

def extRefs_A20240142029_0 : List ExtParaRef := [⟨"§ 11, stk. 5", "A20240142029", "24", 0⟩, ⟨"§ 11, stk. 5", "A20240142029", "25", 2⟩, ⟨"§ 11, stk. 5", "A20240142029", "28", 1⟩, ⟨"§ 11, stk. 5", "A20240142029", "32", 1⟩, ⟨"§ 11, stk. 5", "A20240142029", "33", 0⟩, ⟨"§ 11, stk. 5", "A20240142029", "34", 0⟩]
def expectedExtFaults_A20240142029_0 : List ParaFault := []
theorem ext_verified_A20240142029_0 : checkExtParaRefsTo DkLaw.D.A20240142029.law extRefs_A20240142029_0 = expectedExtFaults_A20240142029_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20260043229", "61 a", 1⟩, ⟨"§ 3, stk. 4", "A20260043229", "5", 3⟩, ⟨"§ 5, stk. 1", "A20260043229", "5", 3⟩, ⟨"§ 5, stk. 1", "A20260043229", "61 a", 1⟩, ⟨"§ 9", "A20260043229", "5", 1⟩, ⟨"§ 11, stk. 4", "A20260043229", "345", 0⟩, ⟨"§ 14 a", "A20260043229", "62", 1⟩, ⟨"§ 14 a", "A20260043229", "62", 4⟩, ⟨"§ 18, stk. 1", "A20260043229", "11", 4⟩, ⟨"§ 18, stk. 1", "A20260043229", "345", 12⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 18, stk. 1", "A20260043229 § 11", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.A20250153729
