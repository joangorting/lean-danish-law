import DkLaw.Basic
import DkLaw.D.A20190073529
import DkLaw.D.A20250129829

namespace DkLaw.C.B20070142705
open DkLaw

def extRefs_A20190073529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190073529", "8", 6⟩]
def expectedExtFaults_A20190073529_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20190073529 § 8", "repealed_para"⟩]
theorem ext_verified_A20190073529_0 : checkExtParaRefsTo DkLaw.D.A20190073529.law extRefs_A20190073529_0 = expectedExtFaults_A20190073529_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250129829", "124", 7⟩, ⟨"§ 4, stk. 2", "A20250129829", "124", 1⟩, ⟨"§ 13, stk. 1", "A20250129829", "124", 3⟩, ⟨"§ 15, stk. 1", "A20250129829", "124", 3⟩, ⟨"§ 15, stk. 3", "A20250129829", "124", 3⟩, ⟨"§ 16, stk. 1", "A20250129829", "124", 3⟩, ⟨"§ 19", "A20250129829", "124", 3⟩, ⟨"§ 19", "A20250129829", "16", 1⟩, ⟨"§ 19", "A20250129829", "17", 1⟩, ⟨"Indledning (hjemmel)", "A20250129829", "124", 8⟩, ⟨"Indledning (hjemmel)", "A20250129829", "124", 10⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 2, stk. 2", "A20250129829 § 124, stk. 7", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20250129829 § 124, stk. 8", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20250129829 § 124, stk. 10", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20070142705
