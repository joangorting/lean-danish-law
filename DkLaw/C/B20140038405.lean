import DkLaw.Basic
import DkLaw.D.B20260093405
import DkLaw.D.B20260110105

namespace DkLaw.C.B20140038405
open DkLaw

def extRefs_B20260093405_0 : List ExtParaRef := [⟨"§ 43", "B20260093405", "38", 5⟩]
def expectedExtFaults_B20260093405_0 : List ParaFault := [⟨"§ 43", "B20260093405 § 38", "missing_para"⟩]
theorem ext_verified_B20260093405_0 : checkExtParaRefsTo DkLaw.D.B20260093405.law extRefs_B20260093405_0 = expectedExtFaults_B20260093405_0 := by decide +kernel

def extRefs_B20260110105_0 : List ExtParaRef := [⟨"§ 13, stk. 4", "B20260110105", "5", 3⟩, ⟨"§ 13, stk. 4", "B20260110105", "5", 4⟩, ⟨"§ 13, stk. 4", "B20260110105", "5", 5⟩]
def expectedExtFaults_B20260110105_0 : List ParaFault := [⟨"§ 13, stk. 4", "B20260110105 § 5, stk. 3", "stk_out_of_range"⟩, ⟨"§ 13, stk. 4", "B20260110105 § 5, stk. 4", "stk_out_of_range"⟩, ⟨"§ 13, stk. 4", "B20260110105 § 5, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_B20260110105_0 : checkExtParaRefsTo DkLaw.D.B20260110105.law extRefs_B20260110105_0 = expectedExtFaults_B20260110105_0 := by decide +kernel

end DkLaw.C.B20140038405
