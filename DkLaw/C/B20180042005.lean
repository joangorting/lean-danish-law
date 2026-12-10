import DkLaw.Basic
import DkLaw.D.A20240124329

namespace DkLaw.C.B20180042005
open DkLaw

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240124329", "51", 5⟩, ⟨"§ 2, stk. 2", "A20240124329", "51", 5⟩, ⟨"§ 3, stk. 1", "A20240124329", "51", 5⟩, ⟨"§ 4, stk. 1", "A20240124329", "51", 1⟩, ⟨"§ 5", "A20240124329", "51", 5⟩, ⟨"§ 6, stk. 1", "A20240124329", "51", 2⟩, ⟨"§ 6, stk. 3", "A20240124329", "51", 5⟩, ⟨"§ 6, stk. 4", "A20240124329", "51", 3⟩, ⟨"§ 9, stk. 1", "A20240124329", "51 a", 3⟩, ⟨"Indledning (hjemmel)", "A20240124329", "51", 6⟩, ⟨"Indledning (hjemmel)", "A20240124329", "51 a", 4⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

end DkLaw.C.B20180042005
