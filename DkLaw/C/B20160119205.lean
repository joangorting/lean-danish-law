import DkLaw.Basic
import DkLaw.D.A20230109329

namespace DkLaw.C.B20160119205
open DkLaw

def extRefs_A20230109329_0 : List ExtParaRef := [⟨"§ 1", "A20230109329", "30", 1⟩, ⟨"§ 1", "A20230109329", "30", 2⟩, ⟨"Indledning (hjemmel)", "A20230109329", "30", 3⟩]
def expectedExtFaults_A20230109329_0 : List ParaFault := []
theorem ext_verified_A20230109329_0 : checkExtParaRefsTo DkLaw.D.A20230109329.law extRefs_A20230109329_0 = expectedExtFaults_A20230109329_0 := by decide +kernel

end DkLaw.C.B20160119205
