import DkLaw.Basic
import DkLaw.D.A20220022129
import DkLaw.D.A20240033529

namespace DkLaw.C.B20230143605
open DkLaw

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "16", 3⟩, ⟨"Indledning (hjemmel)", "A20220022129", "32", 9⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240033529", "1", 1⟩, ⟨"§ 1, stk. 1", "A20240033529", "49", 0⟩, ⟨"§ 4, stk. 2", "A20240033529", "57", 0⟩, ⟨"Indledning (hjemmel)", "A20240033529", "4", 4⟩, ⟨"Indledning (hjemmel)", "A20240033529", "57", 0⟩, ⟨"Indledning (hjemmel)", "A20240033529", "70", 1⟩, ⟨"Indledning (hjemmel)", "A20240033529", "71 a", 2⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

end DkLaw.C.B20230143605
