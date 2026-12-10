import DkLaw.Basic
import DkLaw.D.A20060066729

namespace DkLaw.C.B20210251805
open DkLaw

def extRefs_A20060066729_0 : List ExtParaRef := [⟨"§ 6, stk. 5", "A20060066729", "11 a", 0⟩, ⟨"§ 6, stk. 5", "A20060066729", "11 c", 0⟩, ⟨"§ 6, stk. 5", "A20060066729", "11 d", 0⟩, ⟨"§ 11, stk. 5", "A20060066729", "11 a", 0⟩, ⟨"§ 17, stk. 5", "A20060066729", "11 a", 0⟩, ⟨"§ 24, stk. 1", "A20060066729", "11 b", 0⟩, ⟨"Indledning (hjemmel)", "A20060066729", "11 b", 2⟩, ⟨"Indledning (hjemmel)", "A20060066729", "11 b", 4⟩]
def expectedExtFaults_A20060066729_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20060066729 § 11 b, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20060066729_0 : checkExtParaRefsTo DkLaw.D.A20060066729.law extRefs_A20060066729_0 = expectedExtFaults_A20060066729_0 := by decide +kernel

end DkLaw.C.B20210251805
