import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20230058405
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1", "A20230033929", "7", 0⟩, ⟨"§ 1", "A20230033929", "39", 1⟩, ⟨"§ 1", "A20230033929", "60", 1⟩, ⟨"§ 1", "A20230033929", "44 c", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104 a", 1⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20230058405
