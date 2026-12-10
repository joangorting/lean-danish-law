import DkLaw.Basic
import DkLaw.D.A20230109129

namespace DkLaw.C.B20250147105
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230109129", "20", 1⟩, ⟨"§ 1, stk. 1", "A20230109129", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20230109129", "110 a", 0⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20250147105
