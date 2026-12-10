import DkLaw.Basic
import DkLaw.D.A20190077929

namespace DkLaw.C.B20080117605
open DkLaw

def extRefs_A20190077929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190077929", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20190077929", "58", 2⟩]
def expectedExtFaults_A20190077929_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20190077929 § 58", "repealed_para"⟩]
theorem ext_verified_A20190077929_0 : checkExtParaRefsTo DkLaw.D.A20190077929.law extRefs_A20190077929_0 = expectedExtFaults_A20190077929_0 := by decide +kernel

end DkLaw.C.B20080117605
