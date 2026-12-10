import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229

namespace DkLaw.C.B20230146405
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20260064129", "11", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 7, stk. 2", "A20260064129 § 11", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260064229", "81", 5⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

end DkLaw.C.B20230146405
