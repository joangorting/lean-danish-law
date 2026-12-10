import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20170061705
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1", "A20260043229", "175 b", 1⟩, ⟨"§ 1", "A20260043229", "175 b", 2⟩, ⟨"§ 4, stk. 1", "A20260043229", "175 b", 1⟩, ⟨"§ 4, stk. 1", "A20260043229", "175 b", 2⟩, ⟨"§ 4, stk. 2", "A20260043229", "175 b", 1⟩, ⟨"§ 4, stk. 2", "A20260043229", "175 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "143", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 1", "A20260043229 § 175 b", "repealed_para"⟩, ⟨"§ 1", "A20260043229 § 175 b", "repealed_para"⟩, ⟨"§ 4, stk. 1", "A20260043229 § 175 b", "repealed_para"⟩, ⟨"§ 4, stk. 1", "A20260043229 § 175 b", "repealed_para"⟩, ⟨"§ 4, stk. 2", "A20260043229 § 175 b", "repealed_para"⟩, ⟨"§ 4, stk. 2", "A20260043229 § 175 b", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20170061705
