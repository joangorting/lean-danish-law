import DkLaw.Basic
import DkLaw.D.A20040035130

namespace DkLaw.C.B20100031805
open DkLaw

def extRefs_A20040035130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20040035130", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20040035130", "4", 2⟩]
def expectedExtFaults_A20040035130_0 : List ParaFault := []
theorem ext_verified_A20040035130_0 : checkExtParaRefsTo DkLaw.D.A20040035130.law extRefs_A20040035130_0 = expectedExtFaults_A20040035130_0 := by decide +kernel

end DkLaw.C.B20100031805
