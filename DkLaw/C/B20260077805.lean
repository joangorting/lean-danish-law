import DkLaw.Basic
import DkLaw.D.A20110063529

namespace DkLaw.C.B20260077805
open DkLaw

def extRefs_A20110063529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20110063529", "1 a", 0⟩, ⟨"§ 2, stk. 1", "A20110063529", "1 a", 1⟩, ⟨"§ 2, stk. 1", "A20110063529", "1 a", 2⟩, ⟨"§ 3, stk. 1", "A20110063529", "1 a", 2⟩, ⟨"§ 4, stk. 2", "A20110063529", "1 a", 2⟩, ⟨"§ 5, stk. 1", "A20110063529", "1 a", 1⟩, ⟨"§ 5, stk. 5", "A20110063529", "1 a", 2⟩, ⟨"Indledning (hjemmel)", "A20110063529", "1 a", 6⟩, ⟨"Indledning (hjemmel)", "A20110063529", "1 a", 7⟩]
def expectedExtFaults_A20110063529_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20110063529 § 1 a, stk. 6", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20110063529 § 1 a, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20110063529_0 : checkExtParaRefsTo DkLaw.D.A20110063529.law extRefs_A20110063529_0 = expectedExtFaults_A20110063529_0 := by decide +kernel

end DkLaw.C.B20260077805
