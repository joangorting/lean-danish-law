import DkLaw.Basic
import DkLaw.D.A20170001329

namespace DkLaw.C.B20080028005
open DkLaw

def extRefs_A20170001329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170001329", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20170001329", "17", 1⟩, ⟨"Indledning (hjemmel)", "A20170001329", "20", 2⟩]
def expectedExtFaults_A20170001329_0 : List ParaFault := []
theorem ext_verified_A20170001329_0 : checkExtParaRefsTo DkLaw.D.A20170001329.law extRefs_A20170001329_0 = expectedExtFaults_A20170001329_0 := by decide +kernel

end DkLaw.C.B20080028005
