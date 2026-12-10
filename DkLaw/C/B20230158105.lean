import DkLaw.Basic
import DkLaw.D.A20230109129

namespace DkLaw.C.B20230158105
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 2", "A20230109129", "11", 0⟩, ⟨"§ 30, stk. 1", "A20230109129", "116", 0⟩, ⟨"§ 30, stk. 2", "A20230109129", "116", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "39 b", 3⟩, ⟨"Indledning (hjemmel)", "A20230109129", "40", 8⟩, ⟨"Indledning (hjemmel)", "A20230109129", "56", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "60", 6⟩, ⟨"Indledning (hjemmel)", "A20230109129", "64", 4⟩, ⟨"Indledning (hjemmel)", "A20230109129", "117", 0⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20230158105
