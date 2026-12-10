import DkLaw.Basic
import DkLaw.D.A20150112329

namespace DkLaw.C.B20120001305
open DkLaw

def extRefs_A20150112329_0 : List ExtParaRef := [⟨"§ 1", "A20150112329", "5", 1⟩, ⟨"§ 1", "A20150112329", "2", 0⟩, ⟨"§ 1", "A20150112329", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20150112329", "5", 3⟩]
def expectedExtFaults_A20150112329_0 : List ParaFault := []
theorem ext_verified_A20150112329_0 : checkExtParaRefsTo DkLaw.D.A20150112329.law extRefs_A20150112329_0 = expectedExtFaults_A20150112329_0 := by decide +kernel

end DkLaw.C.B20120001305
