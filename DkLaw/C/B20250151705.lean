import DkLaw.Basic
import DkLaw.D.A20220022129

namespace DkLaw.C.B20250151705
open DkLaw

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20220022129", "32", 10⟩, ⟨"Indledning (hjemmel)", "A20220022129", "32", 11⟩, ⟨"Indledning (hjemmel)", "A20220022129", "32", 12⟩, ⟨"Indledning (hjemmel)", "A20220022129", "32", 13⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20220022129 § 32, stk. 13", "stk_out_of_range"⟩]
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

end DkLaw.C.B20250151705
