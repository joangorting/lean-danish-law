import DkLaw.Basic
import DkLaw.D.A20220022129

namespace DkLaw.C.B20250005505
open DkLaw

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20220022129", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20220022129", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20220022129", "22", 2⟩, ⟨"Indledning (hjemmel)", "A20220022129", "22", 3⟩, ⟨"Indledning (hjemmel)", "A20220022129", "32", 10⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

end DkLaw.C.B20250005505
