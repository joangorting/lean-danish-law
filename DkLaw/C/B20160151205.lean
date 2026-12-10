import DkLaw.Basic
import DkLaw.D.A20220022129

namespace DkLaw.C.B20160151205
open DkLaw

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20220022129", "1", 4⟩, ⟨"Indledning (hjemmel)", "A20220022129", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20220022129", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20220022129", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20220022129", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20220022129", "32", 8⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20220022129 § 1, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

end DkLaw.C.B20160151205
