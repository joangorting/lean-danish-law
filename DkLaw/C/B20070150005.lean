import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20070150005
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260043229", "20", 1⟩, ⟨"§ 2, stk. 1", "A20260043229", "20", 1⟩, ⟨"§ 4, stk. 1", "A20260043229", "21", 2⟩, ⟨"§ 4, stk. 2", "A20260043229", "20", 1⟩, ⟨"§ 5, stk. 4", "A20260043229", "20", 1⟩, ⟨"§ 6, stk. 3", "A20260043229", "108", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260043229 § 20", "repealed_para"⟩, ⟨"§ 2, stk. 1", "A20260043229 § 20", "repealed_para"⟩, ⟨"§ 4, stk. 1", "A20260043229 § 21", "repealed_para"⟩, ⟨"§ 4, stk. 2", "A20260043229 § 20", "repealed_para"⟩, ⟨"§ 5, stk. 4", "A20260043229 § 20", "repealed_para"⟩, ⟨"§ 6, stk. 3", "A20260043229 § 108", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20070150005
