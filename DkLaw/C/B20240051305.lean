import DkLaw.Basic
import DkLaw.D.A20240039129

namespace DkLaw.C.B20240051305
open DkLaw

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240039129", "4", 1⟩, ⟨"§ 1, stk. 2", "A20240039129", "5", 0⟩, ⟨"§ 18, stk. 2", "A20240039129", "3", 1⟩, ⟨"§ 23, stk. 4", "A20240039129", "34", 0⟩, ⟨"Indledning (hjemmel)", "A20240039129", "3 a", 7⟩, ⟨"Indledning (hjemmel)", "A20240039129", "3 b", 2⟩, ⟨"Indledning (hjemmel)", "A20240039129", "34", 1⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := []
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

end DkLaw.C.B20240051305
