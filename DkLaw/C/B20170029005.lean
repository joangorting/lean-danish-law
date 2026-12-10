import DkLaw.Basic
import DkLaw.D.A20170051029

namespace DkLaw.C.B20170029005
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20170051029", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20170051029", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20170051029", "27", 1⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

end DkLaw.C.B20170029005
