import DkLaw.Basic
import DkLaw.D.A20240015229
import DkLaw.D.A20240033529

namespace DkLaw.C.B20190130605
open DkLaw

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 4", "A20240015229", "26", 5⟩, ⟨"§ 4", "A20240015229", "36", 1⟩, ⟨"§ 5, stk. 2", "A20240015229", "6", 2⟩, ⟨"§ 5, stk. 2", "A20240015229", "6", 3⟩, ⟨"§ 5, stk. 2", "A20240015229", "8", 2⟩, ⟨"§ 5, stk. 2", "A20240015229", "8", 3⟩, ⟨"§ 7", "A20240015229", "3", 4⟩, ⟨"§ 7", "A20240015229", "3", 5⟩, ⟨"§ 10", "A20240015229", "3", 4⟩, ⟨"§ 10", "A20240015229", "3", 5⟩, ⟨"§ 10", "A20240015229", "34", 1⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240033529", "1", 1⟩, ⟨"§ 1, stk. 1", "A20240033529", "49", 0⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

end DkLaw.C.B20190130605
