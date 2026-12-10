import DkLaw.Basic
import DkLaw.D.A20200135329

namespace DkLaw.C.B20120141205
open DkLaw

def extRefs_A20200135329_0 : List ExtParaRef := [⟨"§ 1", "A20200135329", "5 a", 0⟩, ⟨"§ 4, stk. 3", "A20200135329", "5 a", 0⟩, ⟨"§ 7, stk. 1", "A20200135329", "15", 4⟩, ⟨"§ 7, stk. 2", "A20200135329", "15", 5⟩, ⟨"§ 7, stk. 2", "A20200135329", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20200135329", "15", 3⟩]
def expectedExtFaults_A20200135329_0 : List ParaFault := [⟨"§ 1", "A20200135329 § 5 a", "missing_para"⟩, ⟨"§ 4, stk. 3", "A20200135329 § 5 a", "missing_para"⟩]
theorem ext_verified_A20200135329_0 : checkExtParaRefsTo DkLaw.D.A20200135329.law extRefs_A20200135329_0 = expectedExtFaults_A20200135329_0 := by decide +kernel

end DkLaw.C.B20120141205
