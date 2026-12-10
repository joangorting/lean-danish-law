import DkLaw.Basic
import DkLaw.D.A20170100229
import DkLaw.D.A20180111529
import DkLaw.D.A20240015229

namespace DkLaw.C.B20030035305
open DkLaw

def extRefs_A20170100229_0 : List ExtParaRef := [⟨"§ 5", "A20170100229", "5", 0⟩, ⟨"§ 5", "A20170100229", "6", 0⟩, ⟨"§ 5", "A20170100229", "7", 0⟩]
def expectedExtFaults_A20170100229_0 : List ParaFault := []
theorem ext_verified_A20170100229_0 : checkExtParaRefsTo DkLaw.D.A20170100229.law extRefs_A20170100229_0 = expectedExtFaults_A20170100229_0 := by decide +kernel

def extRefs_A20180111529_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20180111529", "9", 0⟩, ⟨"§ 3, stk. 2", "A20180111529", "29", 0⟩]
def expectedExtFaults_A20180111529_0 : List ParaFault := []
theorem ext_verified_A20180111529_0 : checkExtParaRefsTo DkLaw.D.A20180111529.law extRefs_A20180111529_0 = expectedExtFaults_A20180111529_0 := by decide +kernel

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20240015229", "14", 1⟩, ⟨"§ 11, stk. 3", "A20240015229", "12", 0⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

end DkLaw.C.B20030035305
