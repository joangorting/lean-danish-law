import DkLaw.Basic
import DkLaw.D.A20190112129
import DkLaw.D.A20250129429
import DkLaw.D.A20260044229

namespace DkLaw.C.A20260080430
open DkLaw

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"§ 11, stk. 4", "A20190112129", "10", 2⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := []
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 15, stk. 6", "A20250129429", "50", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 16, stk. 3", "A20260044229", "72", 10⟩, ⟨"§ 16, stk. 3", "A20260044229", "72", 11⟩, ⟨"§ 16, stk. 4", "A20260044229", "72", 11⟩, ⟨"§ 16, stk. 4", "A20260044229", "72", 12⟩, ⟨"§ 16, stk. 5", "A20260044229", "72", 12⟩, ⟨"§ 16, stk. 5", "A20260044229", "72", 13⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := [⟨"§ 16, stk. 5", "A20260044229 § 72, stk. 13", "stk_out_of_range"⟩]
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.A20260080430
