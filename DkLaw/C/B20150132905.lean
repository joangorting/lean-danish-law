import DkLaw.Basic
import DkLaw.D.A20230109129

namespace DkLaw.C.B20150132905
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20230109129", "9", 0⟩, ⟨"§ 3, stk. 1", "A20230109129", "58", 0⟩, ⟨"§ 3, stk. 3", "A20230109129", "5", 1⟩, ⟨"§ 3, stk. 3", "A20230109129", "5", 2⟩, ⟨"§ 3, stk. 3", "A20230109129", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20230109129", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20230109129", "102", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "113", 4⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20150132905
