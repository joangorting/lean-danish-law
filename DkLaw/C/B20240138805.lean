import DkLaw.Basic
import DkLaw.D.A20180106929

namespace DkLaw.C.B20240138805
open DkLaw

def extRefs_A20180106929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20180106929", "21", 3⟩]
def expectedExtFaults_A20180106929_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20180106929 § 21", "repealed_para"⟩]
theorem ext_verified_A20180106929_0 : checkExtParaRefsTo DkLaw.D.A20180106929.law extRefs_A20180106929_0 = expectedExtFaults_A20180106929_0 := by decide +kernel

end DkLaw.C.B20240138805
