import DkLaw.Basic
import DkLaw.D.A20240116129
import DkLaw.D.A20240116629

namespace DkLaw.C.B20210024305
open DkLaw

def extRefs_A20240116129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240116129", "3 a", 2⟩]
def expectedExtFaults_A20240116129_0 : List ParaFault := []
theorem ext_verified_A20240116129_0 : checkExtParaRefsTo DkLaw.D.A20240116129.law extRefs_A20240116129_0 = expectedExtFaults_A20240116129_0 := by decide +kernel

def extRefs_A20240116629_0 : List ExtParaRef := [⟨"§ 2", "A20240116629", "2", 0⟩]
def expectedExtFaults_A20240116629_0 : List ParaFault := []
theorem ext_verified_A20240116629_0 : checkExtParaRefsTo DkLaw.D.A20240116629.law extRefs_A20240116629_0 = expectedExtFaults_A20240116629_0 := by decide +kernel

end DkLaw.C.B20210024305
