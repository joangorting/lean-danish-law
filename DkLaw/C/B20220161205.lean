import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20190078729

namespace DkLaw.C.B20220161205
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 10, stk. 3", "A20120010129", "9", 0⟩, ⟨"§ 11, stk. 2", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20190078729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190078729", "16 c", 1⟩]
def expectedExtFaults_A20190078729_0 : List ParaFault := []
theorem ext_verified_A20190078729_0 : checkExtParaRefsTo DkLaw.D.A20190078729.law extRefs_A20190078729_0 = expectedExtFaults_A20190078729_0 := by decide +kernel

end DkLaw.C.B20220161205
