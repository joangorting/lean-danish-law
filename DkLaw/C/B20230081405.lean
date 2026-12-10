import DkLaw.Basic
import DkLaw.D.A20220022129
import DkLaw.D.A20240033529

namespace DkLaw.C.B20230081405
open DkLaw

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "20 b", 0⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"§ 1", "A20240033529", "1", 1⟩, ⟨"§ 1", "A20240033529", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20240033529", "70", 0⟩, ⟨"Indledning (hjemmel)", "A20240033529", "73 a", 4⟩, ⟨"Indledning (hjemmel)", "A20240033529", "73 a", 5⟩, ⟨"Indledning (hjemmel)", "A20240033529", "73 a", 6⟩, ⟨"Indledning (hjemmel)", "A20240033529", "74 a", 0⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

end DkLaw.C.B20230081405
