import DkLaw.Basic
import DkLaw.D.A20230070329

namespace DkLaw.C.B20110019305
open DkLaw

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230070329", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "58", 4⟩, ⟨"Indledning (hjemmel)", "A20230070329", "61 d", 2⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

end DkLaw.C.B20110019305
