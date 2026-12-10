import DkLaw.Basic
import DkLaw.D.A20140071830

namespace DkLaw.C.B20150065705
open DkLaw

def extRefs_A20140071830_0 : List ExtParaRef := [⟨"§ 1", "A20140071830", "7", 2⟩, ⟨"§ 5", "A20140071830", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20140071830", "7", 5⟩, ⟨"Indledning (hjemmel)", "A20140071830", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20140071830", "8", 2⟩]
def expectedExtFaults_A20140071830_0 : List ParaFault := []
theorem ext_verified_A20140071830_0 : checkExtParaRefsTo DkLaw.D.A20140071830.law extRefs_A20140071830_0 = expectedExtFaults_A20140071830_0 := by decide +kernel

end DkLaw.C.B20150065705
