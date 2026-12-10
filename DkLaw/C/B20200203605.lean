import DkLaw.Basic
import DkLaw.D.A20250045729
import DkLaw.D.A20250129829

namespace DkLaw.C.B20200203605
open DkLaw

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "735", 6⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129829", "735", 1⟩, ⟨"§ 1, stk. 1", "A20250129829", "735", 2⟩, ⟨"§ 1, stk. 1", "A20250129829", "735", 3⟩, ⟨"§ 1, stk. 1", "A20250129829", "735", 4⟩, ⟨"§ 1, stk. 1", "A20250129829", "735", 5⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20250129829 § 735, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20200203605
