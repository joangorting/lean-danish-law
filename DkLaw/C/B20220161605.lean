import DkLaw.Basic
import DkLaw.D.A20190077929

namespace DkLaw.C.B20220161605
open DkLaw

def extRefs_A20190077929_0 : List ExtParaRef := [⟨"§ 4", "A20190077929", "14", 8⟩, ⟨"Indledning (hjemmel)", "A20190077929", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20190077929", "46", 2⟩, ⟨"Indledning (hjemmel)", "A20190077929", "48 a", 0⟩]
def expectedExtFaults_A20190077929_0 : List ParaFault := []
theorem ext_verified_A20190077929_0 : checkExtParaRefsTo DkLaw.D.A20190077929.law extRefs_A20190077929_0 = expectedExtFaults_A20190077929_0 := by decide +kernel

end DkLaw.C.B20220161605
