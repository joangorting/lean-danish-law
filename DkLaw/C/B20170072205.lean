import DkLaw.Basic
import DkLaw.D.A20220022129
import DkLaw.D.A20240033529
import DkLaw.D.A20250100129

namespace DkLaw.C.B20170072205
open DkLaw

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20220022129", "16", 3⟩, ⟨"Indledning (hjemmel)", "A20220022129", "32", 8⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"§ 9", "A20240033529", "55", 0⟩, ⟨"Indledning (hjemmel)", "A20240033529", "70", 1⟩, ⟨"Indledning (hjemmel)", "A20240033529", "75", 2⟩, ⟨"Indledning (hjemmel)", "A20240033529", "75", 3⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

def extRefs_A20250100129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250100129", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20250100129", "27", 3⟩]
def expectedExtFaults_A20250100129_0 : List ParaFault := []
theorem ext_verified_A20250100129_0 : checkExtParaRefsTo DkLaw.D.A20250100129.law extRefs_A20250100129_0 = expectedExtFaults_A20250100129_0 := by decide +kernel

end DkLaw.C.B20170072205
