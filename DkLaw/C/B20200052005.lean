import DkLaw.Basic
import DkLaw.D.A20230068529
import DkLaw.D.A20240057229

namespace DkLaw.C.B20200052005
open DkLaw

def extRefs_A20230068529_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20230068529", "10", 0⟩, ⟨"§ 6, stk. 3", "A20230068529", "10", 0⟩, ⟨"§ 8", "A20230068529", "14", 1⟩, ⟨"§ 8", "A20230068529", "14", 2⟩, ⟨"§ 8", "A20230068529", "14", 3⟩, ⟨"§ 8", "A20230068529", "14", 4⟩, ⟨"§ 8", "A20230068529", "14", 5⟩, ⟨"§ 10, stk. 1", "A20230068529", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20230068529", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20230068529", "14", 6⟩]
def expectedExtFaults_A20230068529_0 : List ParaFault := []
theorem ext_verified_A20230068529_0 : checkExtParaRefsTo DkLaw.D.A20230068529.law extRefs_A20230068529_0 = expectedExtFaults_A20230068529_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20240057229", "29 c", 0⟩, ⟨"§ 9, stk. 1", "A20240057229", "4 a", 6⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.B20200052005
