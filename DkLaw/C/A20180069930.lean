import DkLaw.Basic
import DkLaw.D.A20210006329
import DkLaw.D.A20260011829

namespace DkLaw.C.A20180069930
open DkLaw

def extRefs_A20210006329_0 : List ExtParaRef := [⟨"§ 1", "A20210006329", "14", 0⟩]
def expectedExtFaults_A20210006329_0 : List ParaFault := []
theorem ext_verified_A20210006329_0 : checkExtParaRefsTo DkLaw.D.A20210006329.law extRefs_A20210006329_0 = expectedExtFaults_A20210006329_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 2", "A20260011829", "122 a", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.A20180069930
