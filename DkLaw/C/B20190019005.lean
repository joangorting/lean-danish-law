import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20170153230

namespace DkLaw.C.B20190019005
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 27, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20170153230_0 : List ExtParaRef := [⟨"§ 1", "A20170153230", "7", 0⟩, ⟨"§ 23, stk. 1", "A20170153230", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20170153230", "7", 4⟩, ⟨"Indledning (hjemmel)", "A20170153230", "7", 8⟩, ⟨"Indledning (hjemmel)", "A20170153230", "26", 1⟩]
def expectedExtFaults_A20170153230_0 : List ParaFault := []
theorem ext_verified_A20170153230_0 : checkExtParaRefsTo DkLaw.D.A20170153230.law extRefs_A20170153230_0 = expectedExtFaults_A20170153230_0 := by decide +kernel

end DkLaw.C.B20190019005
