import DkLaw.Basic
import DkLaw.D.A20200135029

namespace DkLaw.C.B20250102805
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20200135029", "48", 0⟩, ⟨"§ 4", "A20200135029", "40", 0⟩, ⟨"§ 4", "A20200135029", "44 d", 0⟩, ⟨"§ 6, stk. 2", "A20200135029", "44", 0⟩, ⟨"§ 7", "A20200135029", "39", 6⟩, ⟨"§ 7", "A20200135029", "87", 0⟩, ⟨"§ 9, stk. 2", "A20200135029", "48", 0⟩, ⟨"§ 9, stk. 2", "A20200135029", "51 c", 1⟩, ⟨"§ 9, stk. 2", "A20200135029", "51 b", 2⟩, ⟨"§ 10, stk. 1", "A20200135029", "40", 2⟩, ⟨"§ 10, stk. 2", "A20200135029", "40", 3⟩, ⟨"§ 12, stk. 2", "A20200135029", "48", 0⟩, ⟨"§ 12, stk. 6", "A20200135029", "48", 0⟩, ⟨"§ 17", "A20200135029", "40", 6⟩, ⟨"§ 18, stk. 1", "A20200135029", "9 a", 2⟩, ⟨"Indledning (hjemmel)", "A20200135029", "9 a", 3⟩, ⟨"Indledning (hjemmel)", "A20200135029", "39", 5⟩, ⟨"Indledning (hjemmel)", "A20200135029", "40", 5⟩, ⟨"Indledning (hjemmel)", "A20200135029", "40", 6⟩, ⟨"Indledning (hjemmel)", "A20200135029", "40", 7⟩, ⟨"Indledning (hjemmel)", "A20200135029", "48", 1⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := [⟨"§ 4", "A20200135029 § 44 d", "missing_para"⟩, ⟨"§ 7", "A20200135029 § 39, stk. 6", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20200135029 § 39, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

end DkLaw.C.B20250102805
