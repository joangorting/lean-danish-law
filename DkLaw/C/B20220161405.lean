import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20190078629

namespace DkLaw.C.B20220161405
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20190078629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190078629", "34", 2⟩, ⟨"Indledning (hjemmel)", "A20190078629", "34", 4⟩, ⟨"Indledning (hjemmel)", "A20190078629", "34", 6⟩]
def expectedExtFaults_A20190078629_0 : List ParaFault := []
theorem ext_verified_A20190078629_0 : checkExtParaRefsTo DkLaw.D.A20190078629.law extRefs_A20190078629_0 = expectedExtFaults_A20190078629_0 := by decide +kernel

end DkLaw.C.B20220161405
