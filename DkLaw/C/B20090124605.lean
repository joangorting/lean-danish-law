import DkLaw.Basic
import DkLaw.D.A20220022129

namespace DkLaw.C.B20090124605
open DkLaw

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20220022129", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20220022129", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20220022129", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20220022129", "20", 4⟩, ⟨"Indledning (hjemmel)", "A20220022129", "27", 4⟩, ⟨"Indledning (hjemmel)", "A20220022129", "32", 0⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

end DkLaw.C.B20090124605
