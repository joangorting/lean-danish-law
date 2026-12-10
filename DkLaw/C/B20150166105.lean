import DkLaw.Basic
import DkLaw.D.A20250033129

namespace DkLaw.C.B20150166105
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250033129", "97", 3⟩, ⟨"§ 1, stk. 1", "A20250033129", "101", 8⟩, ⟨"§ 1, stk. 1", "A20250033129", "130", 3⟩, ⟨"§ 1, stk. 1", "A20250033129", "354", 0⟩, ⟨"§ 1, stk. 3", "A20250033129", "354", 0⟩, ⟨"Indledning (hjemmel)", "A20250033129", "355", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

end DkLaw.C.B20150166105
