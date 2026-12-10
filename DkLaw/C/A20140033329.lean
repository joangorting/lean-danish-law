import DkLaw.Basic
import DkLaw.D.A20150123829
import DkLaw.D.A20210112229
import DkLaw.D.A20260028529

namespace DkLaw.C.A20140033329
open DkLaw

def extRefs_A20150123829_0 : List ExtParaRef := [⟨"§ 25, stk. 2", "A20150123829", "5", 1⟩, ⟨"§ 49", "A20150123829", "5", 1⟩]
def expectedExtFaults_A20150123829_0 : List ParaFault := []
theorem ext_verified_A20150123829_0 : checkExtParaRefsTo DkLaw.D.A20150123829.law extRefs_A20150123829_0 = expectedExtFaults_A20150123829_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 17", "A20210112229", "6", 0⟩, ⟨"§ 17", "A20210112229", "46", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 11, stk. 3", "A20260028529", "27 a", 0⟩, ⟨"§ 26, stk. 2", "A20260028529", "27", 2⟩, ⟨"§ 26, stk. 2", "A20260028529", "42 g", 3⟩, ⟨"§ 26, stk. 2", "A20260028529", "42 m", 2⟩, ⟨"§ 26, stk. 2", "A20260028529", "47", 7⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.A20140033329
