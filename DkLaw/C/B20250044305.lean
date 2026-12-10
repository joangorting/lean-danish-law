import DkLaw.Basic
import DkLaw.D.A20240014729

namespace DkLaw.C.B20250044305
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 1", "A20240014729", "19 b", 3⟩, ⟨"§ 1", "A20240014729", "30", 1⟩, ⟨"§ 1", "A20240014729", "33", 2⟩, ⟨"§ 1", "A20240014729", "33 b", 0⟩, ⟨"§ 1", "A20240014729", "34 a", 3⟩, ⟨"§ 1", "A20240014729", "52", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "52", 8⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := [⟨"§ 1", "A20240014729 § 33 b", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240014729 § 52, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20250044305
