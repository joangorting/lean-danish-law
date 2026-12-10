import DkLaw.Basic
import DkLaw.D.A20230070329
import DkLaw.D.A20240100829

namespace DkLaw.C.B20240099805
open DkLaw

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230070329", "11", 3⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20240100829", "75", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

end DkLaw.C.B20240099805
