import DkLaw.Basic
import DkLaw.D.A20050057830
import DkLaw.D.A20170038030

namespace DkLaw.C.B20200055005
open DkLaw

def extRefs_A20050057830_0 : List ExtParaRef := [⟨"§ 1", "A20050057830", "1", 2⟩]
def expectedExtFaults_A20050057830_0 : List ParaFault := []
theorem ext_verified_A20050057830_0 : checkExtParaRefsTo DkLaw.D.A20050057830.law extRefs_A20050057830_0 = expectedExtFaults_A20050057830_0 := by decide +kernel

def extRefs_A20170038030_0 : List ExtParaRef := [⟨"§ 1", "A20170038030", "5", 1⟩, ⟨"§ 1", "A20170038030", "5", 3⟩, ⟨"§ 1", "A20170038030", "6", 1⟩, ⟨"§ 1", "A20170038030", "15", 0⟩]
def expectedExtFaults_A20170038030_0 : List ParaFault := []
theorem ext_verified_A20170038030_0 : checkExtParaRefsTo DkLaw.D.A20170038030.law extRefs_A20170038030_0 = expectedExtFaults_A20170038030_0 := by decide +kernel

end DkLaw.C.B20200055005
