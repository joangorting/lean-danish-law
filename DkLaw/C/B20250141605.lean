import DkLaw.Basic
import DkLaw.D.A20210134729

namespace DkLaw.C.B20250141605
open DkLaw

def extRefs_A20210134729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20210134729", "97", 1⟩, ⟨"§ 1, stk. 1", "A20210134729", "5", 2⟩, ⟨"§ 1, stk. 1", "A20210134729", "11", 2⟩, ⟨"§ 2", "A20210134729", "5", 1⟩, ⟨"§ 2", "A20210134729", "5", 2⟩, ⟨"§ 3", "A20210134729", "11", 2⟩, ⟨"§ 3", "A20210134729", "11", 950⟩, ⟨"Indledning (hjemmel)", "A20210134729", "97", 2⟩]
def expectedExtFaults_A20210134729_0 : List ParaFault := [⟨"§ 3", "A20210134729 § 11, stk. 950", "stk_out_of_range"⟩]
theorem ext_verified_A20210134729_0 : checkExtParaRefsTo DkLaw.D.A20210134729.law extRefs_A20210134729_0 = expectedExtFaults_A20210134729_0 := by decide +kernel

end DkLaw.C.B20250141605
