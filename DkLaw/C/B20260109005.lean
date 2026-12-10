import DkLaw.Basic
import DkLaw.D.A20230109129

namespace DkLaw.C.B20260109005
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 2", "A20230109129", "3", 1⟩, ⟨"§ 2", "A20230109129", "58", 0⟩, ⟨"§ 9, stk. 1", "A20230109129", "117", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "56", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "60", 6⟩, ⟨"Indledning (hjemmel)", "A20230109129", "117", 1⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20260109005
