import DkLaw.Basic
import DkLaw.D.A20180069230

namespace DkLaw.C.B20210218005
open DkLaw

def extRefs_A20180069230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20180069230", "3", 4⟩]
def expectedExtFaults_A20180069230_0 : List ParaFault := []
theorem ext_verified_A20180069230_0 : checkExtParaRefsTo DkLaw.D.A20180069230.law extRefs_A20180069230_0 = expectedExtFaults_A20180069230_0 := by decide +kernel

end DkLaw.C.B20210218005
