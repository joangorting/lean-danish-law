import DkLaw.Basic
import DkLaw.D.A20230151029

namespace DkLaw.C.B20170151805
open DkLaw

def extRefs_A20230151029_0 : List ExtParaRef := [⟨"§ 1", "A20230151029", "54", 1⟩, ⟨"Indledning (hjemmel)", "A20230151029", "54", 2⟩, ⟨"Indledning (hjemmel)", "A20230151029", "56", 2⟩]
def expectedExtFaults_A20230151029_0 : List ParaFault := []
theorem ext_verified_A20230151029_0 : checkExtParaRefsTo DkLaw.D.A20230151029.law extRefs_A20230151029_0 = expectedExtFaults_A20230151029_0 := by decide +kernel

end DkLaw.C.B20170151805
