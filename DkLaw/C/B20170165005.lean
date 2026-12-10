import DkLaw.Basic
import DkLaw.D.A20240104529
import DkLaw.D.A20260064129

namespace DkLaw.C.B20170165005
open DkLaw

def extRefs_A20240104529_0 : List ExtParaRef := [⟨"§ 2", "A20240104529", "42 b", 0⟩, ⟨"§ 2", "A20240104529", "42 c", 0⟩, ⟨"§ 3, stk. 1", "A20240104529", "13 a", 0⟩, ⟨"§ 3, stk. 1", "A20240104529", "13 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240104529", "42 e", 3⟩]
def expectedExtFaults_A20240104529_0 : List ParaFault := [⟨"§ 2", "A20240104529 § 42 b", "missing_para"⟩, ⟨"§ 2", "A20240104529 § 42 c", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240104529 § 42 e", "missing_para"⟩]
theorem ext_verified_A20240104529_0 : checkExtParaRefsTo DkLaw.D.A20240104529.law extRefs_A20240104529_0 = expectedExtFaults_A20240104529_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260064129", "141", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20170165005
