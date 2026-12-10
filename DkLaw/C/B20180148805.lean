import DkLaw.Basic
import DkLaw.D.A20240057229

namespace DkLaw.C.B20180148805
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 3", "A20240057229", "5 m", 2⟩, ⟨"§ 3", "A20240057229", "5 m", 3⟩, ⟨"Indledning (hjemmel)", "A20240057229", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20240057229", "5 m", 4⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.B20180148805
