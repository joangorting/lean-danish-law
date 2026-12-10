import DkLaw.Basic
import DkLaw.D.A20250101729

namespace DkLaw.C.B19910033205
open DkLaw

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250101729", "12", 0⟩, ⟨"§ 8, stk. 1", "A20250101729", "12", 0⟩, ⟨"§ 8, stk. 1", "A20250101729", "13", 0⟩, ⟨"§ 9, stk. 3", "A20250101729", "12", 4⟩, ⟨"§ 10", "A20250101729", "17", 0⟩, ⟨"§ 15", "A20250101729", "17", 1⟩, ⟨"§ 18, stk. 1", "A20250101729", "34", 2⟩, ⟨"§ 18, stk. 1", "A20250101729", "12", 0⟩, ⟨"§ 18, stk. 1", "A20250101729", "13", 0⟩, ⟨"§ 18, stk. 2", "A20250101729", "12", 0⟩, ⟨"§ 18, stk. 2", "A20250101729", "13", 0⟩, ⟨"§ 20, stk. 2", "A20250101729", "12", 0⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := [⟨"§ 9, stk. 3", "A20250101729 § 12, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

end DkLaw.C.B19910033205
