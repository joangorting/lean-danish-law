import DkLaw.Basic
import DkLaw.D.A20150112329
import DkLaw.D.A20210051029

namespace DkLaw.C.B20230140705
open DkLaw

def extRefs_A20150112329_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20150112329", "7", 2⟩, ⟨"§ 5, stk. 2", "A20150112329", "2", 0⟩]
def expectedExtFaults_A20150112329_0 : List ParaFault := []
theorem ext_verified_A20150112329_0 : checkExtParaRefsTo DkLaw.D.A20150112329.law extRefs_A20150112329_0 = expectedExtFaults_A20150112329_0 := by decide +kernel

def extRefs_A20210051029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210051029", "48", 5⟩, ⟨"Indledning (hjemmel)", "A20210051029", "65", 2⟩]
def expectedExtFaults_A20210051029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20210051029 § 48, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20210051029_0 : checkExtParaRefsTo DkLaw.D.A20210051029.law extRefs_A20210051029_0 = expectedExtFaults_A20210051029_0 := by decide +kernel

end DkLaw.C.B20230140705
