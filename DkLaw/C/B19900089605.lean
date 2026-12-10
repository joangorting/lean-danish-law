import DkLaw.Basic
import DkLaw.D.A20150123729
import DkLaw.D.A20190081729

namespace DkLaw.C.B19900089605
open DkLaw

def extRefs_A20150123729_0 : List ExtParaRef := [⟨"§ 2", "A20150123729", "24", 2⟩]
def expectedExtFaults_A20150123729_0 : List ParaFault := []
theorem ext_verified_A20150123729_0 : checkExtParaRefsTo DkLaw.D.A20150123729.law extRefs_A20150123729_0 = expectedExtFaults_A20150123729_0 := by decide +kernel

def extRefs_A20190081729_0 : List ExtParaRef := [⟨"§ 3", "A20190081729", "23", 1⟩]
def expectedExtFaults_A20190081729_0 : List ParaFault := []
theorem ext_verified_A20190081729_0 : checkExtParaRefsTo DkLaw.D.A20190081729.law extRefs_A20190081729_0 = expectedExtFaults_A20190081729_0 := by decide +kernel

end DkLaw.C.B19900089605
