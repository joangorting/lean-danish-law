import DkLaw.Basic
import DkLaw.D.A20230109129

namespace DkLaw.C.B20260094905
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230109129", "49", 3⟩, ⟨"§ 1, stk. 2", "A20230109129", "11", 0⟩, ⟨"§ 2", "A20230109129", "49", 3⟩, ⟨"§ 3, stk. 1", "A20230109129", "11", 0⟩, ⟨"§ 3, stk. 2", "A20230109129", "11", 0⟩, ⟨"§ 3, stk. 3", "A20230109129", "11", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "40", 7⟩, ⟨"Indledning (hjemmel)", "A20230109129", "49", 3⟩, ⟨"Indledning (hjemmel)", "A20230109129", "53", 4⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20260094905
