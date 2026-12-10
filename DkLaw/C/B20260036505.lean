import DkLaw.Basic
import DkLaw.D.A20110063529

namespace DkLaw.C.B20260036505
open DkLaw

def extRefs_A20110063529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20110063529", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20110063529", "1", 4⟩, ⟨"Indledning (hjemmel)", "A20110063529", "1", 6⟩, ⟨"Indledning (hjemmel)", "A20110063529", "1 c", 1⟩, ⟨"Indledning (hjemmel)", "A20110063529", "1 f", 0⟩]
def expectedExtFaults_A20110063529_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20110063529 § 1, stk. 6", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20110063529 § 1 c", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20110063529 § 1 f", "missing_para"⟩]
theorem ext_verified_A20110063529_0 : checkExtParaRefsTo DkLaw.D.A20110063529.law extRefs_A20110063529_0 = expectedExtFaults_A20110063529_0 := by decide +kernel

end DkLaw.C.B20260036505
