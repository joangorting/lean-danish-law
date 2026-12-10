import DkLaw.Basic
import DkLaw.D.A20190077929

namespace DkLaw.C.B20140114005
open DkLaw

def extRefs_A20190077929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190077929", "49", 4⟩]
def expectedExtFaults_A20190077929_0 : List ParaFault := []
theorem ext_verified_A20190077929_0 : checkExtParaRefsTo DkLaw.D.A20190077929.law extRefs_A20190077929_0 = expectedExtFaults_A20190077929_0 := by decide +kernel

end DkLaw.C.B20140114005
