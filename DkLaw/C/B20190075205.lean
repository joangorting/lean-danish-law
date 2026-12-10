import DkLaw.Basic
import DkLaw.D.A20160062130

namespace DkLaw.C.B20190075205
open DkLaw

def extRefs_A20160062130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160062130", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20160062130", "4", 8⟩, ⟨"Indledning (hjemmel)", "A20160062130", "5", 6⟩]
def expectedExtFaults_A20160062130_0 : List ParaFault := []
theorem ext_verified_A20160062130_0 : checkExtParaRefsTo DkLaw.D.A20160062130.law extRefs_A20160062130_0 = expectedExtFaults_A20160062130_0 := by decide +kernel

end DkLaw.C.B20190075205
