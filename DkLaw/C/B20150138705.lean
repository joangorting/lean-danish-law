import DkLaw.Basic
import DkLaw.D.A20170000929

namespace DkLaw.C.B20150138705
open DkLaw

def extRefs_A20170000929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170000929", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20170000929", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20170000929", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20170000929", "27", 1⟩, ⟨"Indledning (hjemmel)", "A20170000929", "27", 2⟩, ⟨"Indledning (hjemmel)", "A20170000929", "27", 3⟩]
def expectedExtFaults_A20170000929_0 : List ParaFault := []
theorem ext_verified_A20170000929_0 : checkExtParaRefsTo DkLaw.D.A20170000929.law extRefs_A20170000929_0 = expectedExtFaults_A20170000929_0 := by decide +kernel

end DkLaw.C.B20150138705
