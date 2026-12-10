import DkLaw.Basic
import DkLaw.D.A20220034130
import DkLaw.D.A20220034230

namespace DkLaw.C.B20220075305
open DkLaw

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20220034130", "120", 0⟩, ⟨"§ 1, stk. 2", "A20220034130", "4", 1⟩, ⟨"§ 3", "A20220034130", "120", 0⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20220034230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220034230", "54", 4⟩]
def expectedExtFaults_A20220034230_0 : List ParaFault := []
theorem ext_verified_A20220034230_0 : checkExtParaRefsTo DkLaw.D.A20220034230.law extRefs_A20220034230_0 = expectedExtFaults_A20220034230_0 := by decide +kernel

end DkLaw.C.B20220075305
