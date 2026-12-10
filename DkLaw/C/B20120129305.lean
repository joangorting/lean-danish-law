import DkLaw.Basic
import DkLaw.D.A20240124329

namespace DkLaw.C.B20120129305
open DkLaw

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240124329", "25", 1⟩, ⟨"§ 1, stk. 1", "A20240124329", "29 a", 1⟩, ⟨"§ 1, stk. 2", "A20240124329", "25 a", 1⟩, ⟨"§ 1, stk. 2", "A20240124329", "29 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240124329", "10", 3⟩, ⟨"Indledning (hjemmel)", "A20240124329", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20240124329", "25", 2⟩, ⟨"Indledning (hjemmel)", "A20240124329", "29 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240124329", "51", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

end DkLaw.C.B20120129305
