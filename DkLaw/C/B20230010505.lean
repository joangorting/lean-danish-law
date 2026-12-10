import DkLaw.Basic
import DkLaw.D.A20260046329

namespace DkLaw.C.B20230010505
open DkLaw

def extRefs_A20260046329_0 : List ExtParaRef := [⟨"§ 1", "A20260046329", "2", 0⟩, ⟨"§ 1", "A20260046329", "3", 0⟩, ⟨"§ 1", "A20260046329", "8", 0⟩, ⟨"§ 1", "A20260046329", "9", 0⟩, ⟨"§ 1", "A20260046329", "50", 0⟩, ⟨"§ 1", "A20260046329", "51", 0⟩, ⟨"§ 1", "A20260046329", "60", 1⟩, ⟨"§ 7, stk. 2", "A20260046329", "39", 0⟩, ⟨"§ 7, stk. 2", "A20260046329", "40", 0⟩, ⟨"Indledning (hjemmel)", "A20260046329", "127", 4⟩, ⟨"Indledning (hjemmel)", "A20260046329", "152", 7⟩]
def expectedExtFaults_A20260046329_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260046329 § 127, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20260046329_0 : checkExtParaRefsTo DkLaw.D.A20260046329.law extRefs_A20260046329_0 = expectedExtFaults_A20260046329_0 := by decide +kernel

end DkLaw.C.B20230010505
