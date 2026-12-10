import DkLaw.Basic
import DkLaw.D.A20230069229

namespace DkLaw.C.B20130046405
open DkLaw

def extRefs_A20230069229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230069229", "30", 0⟩, ⟨"§ 1, stk. 1", "A20230069229", "28", 0⟩, ⟨"§ 1, stk. 1", "A20230069229", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20230069229", "6", 2⟩]
def expectedExtFaults_A20230069229_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20230069229 § 30", "missing_para"⟩, ⟨"§ 1, stk. 1", "A20230069229 § 28", "missing_para"⟩, ⟨"§ 1, stk. 1", "A20230069229 § 6", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20230069229 § 6", "missing_para"⟩]
theorem ext_verified_A20230069229_0 : checkExtParaRefsTo DkLaw.D.A20230069229.law extRefs_A20230069229_0 = expectedExtFaults_A20230069229_0 := by decide +kernel

end DkLaw.C.B20130046405
