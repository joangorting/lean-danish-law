import DkLaw.Basic
import DkLaw.D.A20250001729

namespace DkLaw.C.B20180121505
open DkLaw

def extRefs_A20250001729_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20250001729", "4 c", 1⟩, ⟨"§ 17, stk. 2", "A20250001729", "4 c", 1⟩, ⟨"Indledning (hjemmel)", "A20250001729", "4 c", 2⟩, ⟨"Indledning (hjemmel)", "A20250001729", "5 e", 0⟩, ⟨"Indledning (hjemmel)", "A20250001729", "14 a", 2⟩]
def expectedExtFaults_A20250001729_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250001729 § 5 e", "repealed_para"⟩]
theorem ext_verified_A20250001729_0 : checkExtParaRefsTo DkLaw.D.A20250001729.law extRefs_A20250001729_0 = expectedExtFaults_A20250001729_0 := by decide +kernel

end DkLaw.C.B20180121505
