import DkLaw.Basic
import DkLaw.D.A20250045729
import DkLaw.D.A20250129829

namespace DkLaw.C.B20200202605
open DkLaw

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "225", 11⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1", "A20250129829", "225", 0⟩, ⟨"§ 1", "A20250129829", "551", 2⟩, ⟨"§ 1", "A20250129829", "554", 2⟩, ⟨"§ 3", "A20250129829", "225", 4⟩, ⟨"§ 5, stk. 1", "A20250129829", "225", 5⟩, ⟨"§ 6, stk. 1", "A20250129829", "225", 6⟩, ⟨"§ 7", "A20250129829", "225", 7⟩, ⟨"§ 8, stk. 1", "A20250129829", "225", 8⟩, ⟨"§ 9", "A20250129829", "225", 9⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 3", "A20250129829 § 225, stk. 4", "stk_out_of_range"⟩, ⟨"§ 5, stk. 1", "A20250129829 § 225, stk. 5", "stk_out_of_range"⟩, ⟨"§ 6, stk. 1", "A20250129829 § 225, stk. 6", "stk_out_of_range"⟩, ⟨"§ 7", "A20250129829 § 225, stk. 7", "stk_out_of_range"⟩, ⟨"§ 8, stk. 1", "A20250129829 § 225, stk. 8", "stk_out_of_range"⟩, ⟨"§ 9", "A20250129829 § 225, stk. 9", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20200202605
