import DkLaw.Basic
import DkLaw.D.A20220022129
import DkLaw.D.A20240033529

namespace DkLaw.C.B20240156005
open DkLaw

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "20 a", 1⟩, ⟨"Indledning (hjemmel)", "A20220022129", "20 a", 3⟩, ⟨"Indledning (hjemmel)", "A20220022129", "20 b", 0⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240033529", "8 b", 2⟩, ⟨"Indledning (hjemmel)", "A20240033529", "65", 3⟩, ⟨"Indledning (hjemmel)", "A20240033529", "66", 0⟩, ⟨"Indledning (hjemmel)", "A20240033529", "70", 1⟩, ⟨"Indledning (hjemmel)", "A20240033529", "74 a", 0⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

end DkLaw.C.B20240156005
