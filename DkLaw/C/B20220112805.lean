import DkLaw.Basic
import DkLaw.D.A20190078729
import DkLaw.D.A20240069129

namespace DkLaw.C.B20220112805
open DkLaw

def extRefs_A20190078729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190078729", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20190078729", "15", 2⟩]
def expectedExtFaults_A20190078729_0 : List ParaFault := []
theorem ext_verified_A20190078729_0 : checkExtParaRefsTo DkLaw.D.A20190078729.law extRefs_A20190078729_0 = expectedExtFaults_A20190078729_0 := by decide +kernel

def extRefs_A20240069129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240069129", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20240069129", "24", 0⟩]
def expectedExtFaults_A20240069129_0 : List ParaFault := []
theorem ext_verified_A20240069129_0 : checkExtParaRefsTo DkLaw.D.A20240069129.law extRefs_A20240069129_0 = expectedExtFaults_A20240069129_0 := by decide +kernel

end DkLaw.C.B20220112805
