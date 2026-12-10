import DkLaw.Basic
import DkLaw.D.A19800042829
import DkLaw.D.A20060022529

namespace DkLaw.C.B20070137105
open DkLaw

def extRefs_A19800042829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A19800042829", "4", 1⟩]
def expectedExtFaults_A19800042829_0 : List ParaFault := []
theorem ext_verified_A19800042829_0 : checkExtParaRefsTo DkLaw.D.A19800042829.law extRefs_A19800042829_0 = expectedExtFaults_A19800042829_0 := by decide +kernel

def extRefs_A20060022529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20060022529", "4", 0⟩, ⟨"§ 1, stk. 1", "A20060022529", "7", 0⟩, ⟨"§ 1, stk. 1", "A20060022529", "27", 0⟩, ⟨"§ 1, stk. 1", "A20060022529", "28", 0⟩, ⟨"§ 1, stk. 2", "A20060022529", "3", 1⟩, ⟨"§ 1, stk. 2", "A20060022529", "29", 0⟩, ⟨"§ 2, stk. 1", "A20060022529", "11", 1⟩, ⟨"§ 4, stk. 2", "A20060022529", "7", 0⟩, ⟨"§ 5, stk. 2", "A20060022529", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20060022529", "12", 2⟩]
def expectedExtFaults_A20060022529_0 : List ParaFault := []
theorem ext_verified_A20060022529_0 : checkExtParaRefsTo DkLaw.D.A20060022529.law extRefs_A20060022529_0 = expectedExtFaults_A20060022529_0 := by decide +kernel

end DkLaw.C.B20070137105
