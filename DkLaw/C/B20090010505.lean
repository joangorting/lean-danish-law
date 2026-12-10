import DkLaw.Basic
import DkLaw.D.A20070053630

namespace DkLaw.C.B20090010505
open DkLaw

def extRefs_A20070053630_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20070053630", "10", 0⟩, ⟨"§ 12, stk. 2", "A20070053630", "10", 3⟩, ⟨"Indledning (hjemmel)", "A20070053630", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20070053630", "10", 2⟩]
def expectedExtFaults_A20070053630_0 : List ParaFault := [⟨"§ 1, stk. 3", "A20070053630 § 10", "missing_para"⟩, ⟨"§ 12, stk. 2", "A20070053630 § 10", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20070053630 § 10", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20070053630 § 10", "missing_para"⟩]
theorem ext_verified_A20070053630_0 : checkExtParaRefsTo DkLaw.D.A20070053630.law extRefs_A20070053630_0 = expectedExtFaults_A20070053630_0 := by decide +kernel

end DkLaw.C.B20090010505
