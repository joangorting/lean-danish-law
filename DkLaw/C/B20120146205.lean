import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20210006429

namespace DkLaw.C.B20120146205
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20210006429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210006429", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20210006429", "14 a", 0⟩, ⟨"Indledning (hjemmel)", "A20210006429", "15", 2⟩]
def expectedExtFaults_A20210006429_0 : List ParaFault := []
theorem ext_verified_A20210006429_0 : checkExtParaRefsTo DkLaw.D.A20210006429.law extRefs_A20210006429_0 = expectedExtFaults_A20210006429_0 := by decide +kernel

end DkLaw.C.B20120146205
