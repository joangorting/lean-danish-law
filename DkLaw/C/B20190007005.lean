import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260068029

namespace DkLaw.C.B20190007005
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260064129", "81 a", 2⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260064129 § 81 a", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260068029", "30", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := [⟨"§ 3, stk. 1", "A20260068029 § 30", "repealed_para"⟩]
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20190007005
