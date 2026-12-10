import DkLaw.Basic
import DkLaw.D.A20230069029
import DkLaw.D.A20240092729

namespace DkLaw.C.A20180004330
open DkLaw

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 3", "A20230069029", "12", 0⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 3", "A20240092729", "8", 0⟩, ⟨"§ 3", "A20240092729", "15", 1⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.A20180004330
