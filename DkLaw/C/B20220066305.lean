import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.B20260083005

namespace DkLaw.C.B20220066305
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 2", "A20260043229", "5", 1⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_B20260083005_0 : List ExtParaRef := [⟨"§ 2", "B20260083005", "2", 1⟩]
def expectedExtFaults_B20260083005_0 : List ParaFault := []
theorem ext_verified_B20260083005_0 : checkExtParaRefsTo DkLaw.D.B20260083005.law extRefs_B20260083005_0 = expectedExtFaults_B20260083005_0 := by decide +kernel

end DkLaw.C.B20220066305
