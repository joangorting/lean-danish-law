import DkLaw.Basic
import DkLaw.D.A20170051129
import DkLaw.D.A20210112229
import DkLaw.D.A20260067529
import DkLaw.D.A20260067629

namespace DkLaw.C.B20220098605
open DkLaw

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 15, stk. 3", "A20170051129", "5", 4⟩, ⟨"§ 15, stk. 3", "A20170051129", "5", 5⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20260067529_0 : List ExtParaRef := [⟨"§ 27, stk. 7", "A20260067529", "46", 1⟩, ⟨"§ 27, stk. 7", "A20260067529", "46", 2⟩, ⟨"§ 27, stk. 7", "A20260067529", "46", 3⟩, ⟨"§ 27, stk. 7", "A20260067529", "46", 4⟩, ⟨"§ 27, stk. 7", "A20260067529", "46", 5⟩, ⟨"§ 27, stk. 7", "A20260067529", "48", 0⟩, ⟨"Indledning (hjemmel)", "A20260067529", "5", 0⟩]
def expectedExtFaults_A20260067529_0 : List ParaFault := []
theorem ext_verified_A20260067529_0 : checkExtParaRefsTo DkLaw.D.A20260067529.law extRefs_A20260067529_0 = expectedExtFaults_A20260067529_0 := by decide +kernel

def extRefs_A20260067629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260067629", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20260067629", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20260067629", "9", 3⟩]
def expectedExtFaults_A20260067629_0 : List ParaFault := []
theorem ext_verified_A20260067629_0 : checkExtParaRefsTo DkLaw.D.A20260067629.law extRefs_A20260067629_0 = expectedExtFaults_A20260067629_0 := by decide +kernel

end DkLaw.C.B20220098605
