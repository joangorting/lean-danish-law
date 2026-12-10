import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20080040005
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260043229", "170", 1⟩, ⟨"§ 1, stk. 1", "A20260043229", "170", 3⟩, ⟨"§ 1, stk. 1", "A20260043229", "170", 4⟩, ⟨"§ 5, stk. 3", "A20260043229", "124", 2⟩, ⟨"§ 5, stk. 3", "A20260043229", "125", 7⟩, ⟨"§ 5, stk. 3", "A20260043229", "125", 2⟩, ⟨"§ 5, stk. 3", "A20260043229", "125", 5⟩, ⟨"§ 67, stk. 2", "A20260043229", "5", 1⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 5, stk. 3", "A20260043229 § 125, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20080040005
