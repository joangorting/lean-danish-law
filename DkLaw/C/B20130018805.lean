import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260097029

namespace DkLaw.C.B20130018805
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "107", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "110", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "66", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260064129 § 66", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260097029", "52", 1⟩, ⟨"Indledning (hjemmel)", "A20260097029", "54", 1⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20130018805
