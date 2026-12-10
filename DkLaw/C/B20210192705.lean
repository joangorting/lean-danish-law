import DkLaw.Basic
import DkLaw.D.A20210115730

namespace DkLaw.C.B20210192705
open DkLaw

def extRefs_A20210115730_0 : List ExtParaRef := [⟨"§ 1", "A20210115730", "1", 0⟩, ⟨"§ 2", "A20210115730", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20210115730", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20210115730", "6", 2⟩]
def expectedExtFaults_A20210115730_0 : List ParaFault := []
theorem ext_verified_A20210115730_0 : checkExtParaRefsTo DkLaw.D.A20210115730.law extRefs_A20210115730_0 = expectedExtFaults_A20210115730_0 := by decide +kernel

end DkLaw.C.B20210192705
