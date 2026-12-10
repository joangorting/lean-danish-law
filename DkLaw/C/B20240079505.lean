import DkLaw.Basic
import DkLaw.D.A20250045729
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.B20240079505
open DkLaw

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "143 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250045729", "143 b", 8⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129429", "110 c", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129829", "143 a", 1⟩, ⟨"§ 2", "A20250129829", "143 b", 1⟩, ⟨"§ 2", "A20250129829", "143 b", 8⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 2", "A20250129829 § 143 b, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20240079505
