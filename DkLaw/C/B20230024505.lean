import DkLaw.Basic
import DkLaw.D.A20210115530

namespace DkLaw.C.B20230024505
open DkLaw

def extRefs_A20210115530_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210115530", "96", 2⟩, ⟨"Indledning (hjemmel)", "A20210115530", "270", 1⟩]
def expectedExtFaults_A20210115530_0 : List ParaFault := []
theorem ext_verified_A20210115530_0 : checkExtParaRefsTo DkLaw.D.A20210115530.law extRefs_A20210115530_0 = expectedExtFaults_A20210115530_0 := by decide +kernel

end DkLaw.C.B20230024505
