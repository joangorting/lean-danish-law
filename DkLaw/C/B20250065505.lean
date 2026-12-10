import DkLaw.Basic
import DkLaw.D.A20220022129

namespace DkLaw.C.B20250065505
open DkLaw

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20220022129", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20220022129", "17 a", 2⟩, ⟨"Indledning (hjemmel)", "A20220022129", "32", 10⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

end DkLaw.C.B20250065505
