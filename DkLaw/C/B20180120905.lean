import DkLaw.Basic
import DkLaw.D.A20170096929

namespace DkLaw.C.B20180120905
open DkLaw

def extRefs_A20170096929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170096929", "5", 3⟩]
def expectedExtFaults_A20170096929_0 : List ParaFault := []
theorem ext_verified_A20170096929_0 : checkExtParaRefsTo DkLaw.D.A20170096929.law extRefs_A20170096929_0 = expectedExtFaults_A20170096929_0 := by decide +kernel

end DkLaw.C.B20180120905
