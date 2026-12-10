import DkLaw.Basic
import DkLaw.D.A20230104129

namespace DkLaw.C.B20170084205
open DkLaw

def extRefs_A20230104129_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20230104129", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20230104129", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20230104129", "10", 3⟩, ⟨"Indledning (hjemmel)", "A20230104129", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20230104129", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20230104129", "16", 0⟩]
def expectedExtFaults_A20230104129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20230104129 § 10, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20230104129_0 : checkExtParaRefsTo DkLaw.D.A20230104129.law extRefs_A20230104129_0 = expectedExtFaults_A20230104129_0 := by decide +kernel

end DkLaw.C.B20170084205
