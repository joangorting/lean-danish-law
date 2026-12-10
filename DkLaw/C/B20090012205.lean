import DkLaw.Basic
import DkLaw.D.A20170001329

namespace DkLaw.C.B20090012205
open DkLaw

def extRefs_A20170001329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170001329", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20170001329", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20170001329", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20170001329", "20", 0⟩]
def expectedExtFaults_A20170001329_0 : List ParaFault := []
theorem ext_verified_A20170001329_0 : checkExtParaRefsTo DkLaw.D.A20170001329.law extRefs_A20170001329_0 = expectedExtFaults_A20170001329_0 := by decide +kernel

end DkLaw.C.B20090012205
