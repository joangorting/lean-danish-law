import DkLaw.Basic
import DkLaw.D.A20170000929

namespace DkLaw.C.B20120003405
open DkLaw

def extRefs_A20170000929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170000929", "2", 5⟩, ⟨"Indledning (hjemmel)", "A20170000929", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20170000929", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20170000929", "27", 1⟩, ⟨"Indledning (hjemmel)", "A20170000929", "36", 4⟩]
def expectedExtFaults_A20170000929_0 : List ParaFault := []
theorem ext_verified_A20170000929_0 : checkExtParaRefsTo DkLaw.D.A20170000929.law extRefs_A20170000929_0 = expectedExtFaults_A20170000929_0 := by decide +kernel

end DkLaw.C.B20120003405
