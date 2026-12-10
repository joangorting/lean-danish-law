import DkLaw.Basic
import DkLaw.D.A20190079729

namespace DkLaw.C.B20170083605
open DkLaw

def extRefs_A20190079729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190079729", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20190079729", "1 a", 1⟩, ⟨"Indledning (hjemmel)", "A20190079729", "1 a", 5⟩, ⟨"Indledning (hjemmel)", "A20190079729", "1 a", 6⟩]
def expectedExtFaults_A20190079729_0 : List ParaFault := []
theorem ext_verified_A20190079729_0 : checkExtParaRefsTo DkLaw.D.A20190079729.law extRefs_A20190079729_0 = expectedExtFaults_A20190079729_0 := by decide +kernel

end DkLaw.C.B20170083605
