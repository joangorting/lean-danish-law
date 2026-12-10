import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20210032929

namespace DkLaw.C.B20180104405
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 19", "A20120010129", "2", 1⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20210032929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210032929", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20210032929", "12", 6⟩]
def expectedExtFaults_A20210032929_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20210032929 § 12, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20210032929_0 : checkExtParaRefsTo DkLaw.D.A20210032929.law extRefs_A20210032929_0 = expectedExtFaults_A20210032929_0 := by decide +kernel

end DkLaw.C.B20180104405
