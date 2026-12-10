import DkLaw.Basic
import DkLaw.D.A20230042429

namespace DkLaw.C.B20210237105
open DkLaw

def extRefs_A20230042429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230042429", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20230042429", "11", 3⟩]
def expectedExtFaults_A20230042429_0 : List ParaFault := []
theorem ext_verified_A20230042429_0 : checkExtParaRefsTo DkLaw.D.A20230042429.law extRefs_A20230042429_0 = expectedExtFaults_A20230042429_0 := by decide +kernel

end DkLaw.C.B20210237105
