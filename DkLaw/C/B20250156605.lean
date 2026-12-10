import DkLaw.Basic
import DkLaw.D.A20230109129

namespace DkLaw.C.B20250156605
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20230109129", "20", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20230109129", "21", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "21", 2⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20250156605
