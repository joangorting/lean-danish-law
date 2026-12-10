import DkLaw.Basic
import DkLaw.D.A20220022129
import DkLaw.D.A20240033529

namespace DkLaw.C.B20190111505
open DkLaw

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20220022129", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20220022129", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20220022129", "32", 9⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240033529", "55", 1⟩, ⟨"Indledning (hjemmel)", "A20240033529", "65", 1⟩, ⟨"Indledning (hjemmel)", "A20240033529", "75", 1⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

end DkLaw.C.B20190111505
