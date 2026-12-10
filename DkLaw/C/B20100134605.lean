import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20100134605
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260043229", "30", 1⟩, ⟨"§ 6, stk. 2", "A20260043229", "7", 1⟩, ⟨"§ 6, stk. 2", "A20260043229", "8", 1⟩, ⟨"§ 6, stk. 2", "A20260043229", "9", 1⟩, ⟨"§ 6, stk. 2", "A20260043229", "10", 2⟩, ⟨"§ 7, stk. 4", "A20260043229", "10", 2⟩, ⟨"§ 8, stk. 2", "A20260043229", "10", 2⟩, ⟨"§ 9, stk. 2", "A20260043229", "10", 2⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 6, stk. 2", "A20260043229 § 9", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20100134605
