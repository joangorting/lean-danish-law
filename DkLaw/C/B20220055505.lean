import DkLaw.Basic
import DkLaw.D.A20260038129
import DkLaw.D.B20140004105

namespace DkLaw.C.B20220055505
open DkLaw

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 16, stk. 5", "A20260038129", "5 e", 2⟩, ⟨"Indledning (hjemmel)", "A20260038129", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20260038129", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20260038129", "13", 3⟩, ⟨"Indledning (hjemmel)", "A20260038129", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20260038129", "25", 2⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_B20140004105_0 : List ExtParaRef := [⟨"§ 6, stk. 6", "B20140004105", "24", 2⟩]
def expectedExtFaults_B20140004105_0 : List ParaFault := []
theorem ext_verified_B20140004105_0 : checkExtParaRefsTo DkLaw.D.B20140004105.law extRefs_B20140004105_0 = expectedExtFaults_B20140004105_0 := by decide +kernel

end DkLaw.C.B20220055505
