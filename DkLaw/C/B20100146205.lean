import DkLaw.Basic
import DkLaw.D.A20200135329

namespace DkLaw.C.B20100146205
open DkLaw

def extRefs_A20200135329_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20200135329", "9 d", 0⟩, ⟨"§ 7, stk. 1", "A20200135329", "15", 4⟩, ⟨"§ 7, stk. 2", "A20200135329", "15", 5⟩, ⟨"§ 7, stk. 2", "A20200135329", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20200135329", "5", 6⟩, ⟨"Indledning (hjemmel)", "A20200135329", "9 d", 5⟩]
def expectedExtFaults_A20200135329_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20200135329 § 5, stk. 6", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20200135329 § 9 d, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20200135329_0 : checkExtParaRefsTo DkLaw.D.A20200135329.law extRefs_A20200135329_0 = expectedExtFaults_A20200135329_0 := by decide +kernel

end DkLaw.C.B20100146205
