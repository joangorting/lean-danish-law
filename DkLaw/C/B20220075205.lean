import DkLaw.Basic
import DkLaw.D.A20220034130
import DkLaw.D.A20220034230

namespace DkLaw.C.B20220075205
open DkLaw

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20220034130", "6", 1⟩, ⟨"§ 1, stk. 2", "A20220034130", "6", 2⟩, ⟨"§ 1, stk. 2", "A20220034130", "7", 1⟩, ⟨"§ 1, stk. 2", "A20220034130", "7", 2⟩, ⟨"§ 6", "A20220034130", "112", 2⟩, ⟨"§ 10", "A20220034130", "119", 0⟩, ⟨"§ 10", "A20220034130", "120", 0⟩, ⟨"Indledning (hjemmel)", "A20220034130", "113", 4⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20220034230_0 : List ExtParaRef := [⟨"§ 9", "A20220034230", "82", 1⟩]
def expectedExtFaults_A20220034230_0 : List ParaFault := []
theorem ext_verified_A20220034230_0 : checkExtParaRefsTo DkLaw.D.A20220034230.law extRefs_A20220034230_0 = expectedExtFaults_A20220034230_0 := by decide +kernel

end DkLaw.C.B20220075205
