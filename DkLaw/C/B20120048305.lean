import DkLaw.Basic
import DkLaw.D.A20260095329
import DkLaw.D.B20260058905

namespace DkLaw.C.B20120048305
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260095329", "42 a", 5⟩, ⟨"§ 3", "A20260095329", "56 a", 1⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_B20260058905_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "B20260058905", "36", 0⟩]
def expectedExtFaults_B20260058905_0 : List ParaFault := []
theorem ext_verified_B20260058905_0 : checkExtParaRefsTo DkLaw.D.B20260058905.law extRefs_B20260058905_0 = expectedExtFaults_B20260058905_0 := by decide +kernel

end DkLaw.C.B20120048305
