import DkLaw.Basic
import DkLaw.D.A20230109129

namespace DkLaw.C.B20230010605
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20230109129", "58", 0⟩, ⟨"§ 3, stk. 1", "A20230109129", "59", 0⟩, ⟨"§ 3, stk. 1", "A20230109129", "11", 0⟩, ⟨"§ 16, stk. 2", "A20230109129", "119", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "65", 2⟩, ⟨"Indledning (hjemmel)", "A20230109129", "66", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "66", 3⟩, ⟨"Indledning (hjemmel)", "A20230109129", "68", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "117", 1⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20230010605
