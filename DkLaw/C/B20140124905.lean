import DkLaw.Basic
import DkLaw.D.A20240142029
import DkLaw.D.A20260043229
import DkLaw.D.A20260044529

namespace DkLaw.C.B20140124905
open DkLaw

def extRefs_A20240142029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240142029", "22", 5⟩]
def expectedExtFaults_A20240142029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240142029 § 22, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20240142029_0 : checkExtParaRefsTo DkLaw.D.A20240142029.law extRefs_A20240142029_0 = expectedExtFaults_A20240142029_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260043229", "348", 1⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260044529", "205", 1⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := [⟨"§ 3, stk. 2", "A20260044529 § 205", "missing_para"⟩]
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

end DkLaw.C.B20140124905
