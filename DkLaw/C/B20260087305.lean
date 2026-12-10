import DkLaw.Basic
import DkLaw.D.A20240039129
import DkLaw.D.A20240039629

namespace DkLaw.C.B20260087305
open DkLaw

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240039129", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20240039129", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20240039129", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20240039129", "8", 5⟩, ⟨"Indledning (hjemmel)", "A20240039129", "34", 1⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := []
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

def extRefs_A20240039629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240039629", "22", 2⟩]
def expectedExtFaults_A20240039629_0 : List ParaFault := []
theorem ext_verified_A20240039629_0 : checkExtParaRefsTo DkLaw.D.A20240039629.law extRefs_A20240039629_0 = expectedExtFaults_A20240039629_0 := by decide +kernel

end DkLaw.C.B20260087305
