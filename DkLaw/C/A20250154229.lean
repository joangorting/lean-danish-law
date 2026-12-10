import DkLaw.Basic
import DkLaw.D.A20240116229
import DkLaw.D.A20260043229

namespace DkLaw.C.A20250154229
open DkLaw

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 2 i, stk. 5", "A20240116229", "70", 0⟩, ⟨"§ 2 i, stk. 5", "A20240116229", "72", 0⟩, ⟨"§ 3 a, stk. 1", "A20240116229", "32", 0⟩, ⟨"§ 3 a, stk. 2", "A20240116229", "32", 0⟩, ⟨"§ 3 c, stk. 4", "A20240116229", "42", 0⟩, ⟨"§ 3 c, stk. 5", "A20240116229", "96", 0⟩, ⟨"§ 3 c, stk. 5", "A20240116229", "97", 0⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20260043229", "2 d", 1⟩, ⟨"§ 9, stk. 2", "A20260043229", "213", 2⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 5, stk. 3", "A20260043229 § 2 d", "missing_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.A20250154229
