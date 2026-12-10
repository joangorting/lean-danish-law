import DkLaw.Basic
import DkLaw.D.A19960041130

namespace DkLaw.C.B20200166205
open DkLaw

def extRefs_A19960041130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A19960041130", "1", 2⟩, ⟨"Indledning (hjemmel)", "A19960041130", "2", 2⟩]
def expectedExtFaults_A19960041130_0 : List ParaFault := []
theorem ext_verified_A19960041130_0 : checkExtParaRefsTo DkLaw.D.A19960041130.law extRefs_A19960041130_0 = expectedExtFaults_A19960041130_0 := by decide +kernel

end DkLaw.C.B20200166205
