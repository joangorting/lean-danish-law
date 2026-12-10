import DkLaw.Basic
import DkLaw.D.A20260087029

namespace DkLaw.C.B20140069305
open DkLaw

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260087029", "3", 2⟩, ⟨"§ 3, stk. 1", "A20260087029", "20", 3⟩, ⟨"§ 4, stk. 2", "A20260087029", "22", 1⟩, ⟨"§ 6, stk. 1", "A20260087029", "21", 1⟩, ⟨"§ 6, stk. 2", "A20260087029", "21", 3⟩, ⟨"§ 7, stk. 2", "A20260087029", "21", 3⟩, ⟨"§ 10, stk. 1", "A20260087029", "5", 1⟩, ⟨"§ 10, stk. 1", "A20260087029", "5", 2⟩, ⟨"§ 10, stk. 1", "A20260087029", "19 c", 2⟩, ⟨"§ 10, stk. 1", "A20260087029", "19 d", 2⟩, ⟨"§ 10, stk. 1", "A20260087029", "19 d", 4⟩, ⟨"§ 10, stk. 2", "A20260087029", "40", 3⟩, ⟨"§ 12, stk. 1", "A20260087029", "14 b", 2⟩, ⟨"§ 12, stk. 2", "A20260087029", "14 b", 1⟩, ⟨"§ 13, stk. 2", "A20260087029", "19 c", 4⟩, ⟨"§ 13, stk. 2", "A20260087029", "19 c", 5⟩, ⟨"§ 14, stk. 2", "A20260087029", "13", 9⟩, ⟨"§ 18", "A20260087029", "48 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260087029", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20260087029", "19 i", 1⟩, ⟨"Indledning (hjemmel)", "A20260087029", "21", 5⟩, ⟨"Indledning (hjemmel)", "A20260087029", "30 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260087029", "51 b", 3⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := [⟨"§ 14, stk. 2", "A20260087029 § 13, stk. 9", "stk_out_of_range"⟩, ⟨"§ 18", "A20260087029 § 48 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20260087029 § 21, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20140069305
