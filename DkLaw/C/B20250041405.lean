import DkLaw.Basic
import DkLaw.D.A20240039629
import DkLaw.D.A20240069129

namespace DkLaw.C.B20250041405
open DkLaw

def extRefs_A20240039629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240039629", "22", 3⟩]
def expectedExtFaults_A20240039629_0 : List ParaFault := []
theorem ext_verified_A20240039629_0 : checkExtParaRefsTo DkLaw.D.A20240039629.law extRefs_A20240039629_0 = expectedExtFaults_A20240039629_0 := by decide +kernel

def extRefs_A20240069129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240069129", "13", 1⟩]
def expectedExtFaults_A20240069129_0 : List ParaFault := []
theorem ext_verified_A20240069129_0 : checkExtParaRefsTo DkLaw.D.A20240069129.law extRefs_A20240069129_0 = expectedExtFaults_A20240069129_0 := by decide +kernel

end DkLaw.C.B20250041405
