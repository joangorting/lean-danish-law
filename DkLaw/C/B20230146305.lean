import DkLaw.Basic
import DkLaw.D.A20240033529
import DkLaw.D.A20250100129

namespace DkLaw.C.B20230146305
open DkLaw

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240033529", "1", 1⟩, ⟨"§ 1, stk. 1", "A20240033529", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20240033529", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20240033529", "70", 0⟩, ⟨"Indledning (hjemmel)", "A20240033529", "75 a", 0⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

def extRefs_A20250100129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250100129", "19", 1⟩]
def expectedExtFaults_A20250100129_0 : List ParaFault := []
theorem ext_verified_A20250100129_0 : checkExtParaRefsTo DkLaw.D.A20250100129.law extRefs_A20250100129_0 = expectedExtFaults_A20250100129_0 := by decide +kernel

end DkLaw.C.B20230146305
