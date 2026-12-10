import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20230066005
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230033929", "57", 0⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 2⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20230066005
