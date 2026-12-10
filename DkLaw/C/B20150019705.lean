import DkLaw.Basic
import DkLaw.D.A20230109329

namespace DkLaw.C.B20150019705
open DkLaw

def extRefs_A20230109329_0 : List ExtParaRef := [⟨"§ 1", "A20230109329", "38", 5⟩, ⟨"§ 1", "A20230109329", "39", 3⟩, ⟨"§ 1", "A20230109329", "50", 4⟩, ⟨"§ 1", "A20230109329", "66 b", 3⟩, ⟨"§ 1", "A20230109329", "68", 2⟩, ⟨"§ 1", "A20230109329", "75 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230109329", "38", 6⟩, ⟨"Indledning (hjemmel)", "A20230109329", "39", 5⟩, ⟨"Indledning (hjemmel)", "A20230109329", "50", 5⟩, ⟨"Indledning (hjemmel)", "A20230109329", "66 b", 5⟩, ⟨"Indledning (hjemmel)", "A20230109329", "68", 3⟩, ⟨"Indledning (hjemmel)", "A20230109329", "75 a", 2⟩]
def expectedExtFaults_A20230109329_0 : List ParaFault := []
theorem ext_verified_A20230109329_0 : checkExtParaRefsTo DkLaw.D.A20230109329.law extRefs_A20230109329_0 = expectedExtFaults_A20230109329_0 := by decide +kernel

end DkLaw.C.B20150019705
