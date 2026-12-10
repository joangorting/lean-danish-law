import DkLaw.Basic
import DkLaw.D.A20180021929
import DkLaw.D.A20210068629
import DkLaw.D.A20220034130
import DkLaw.D.A20240005329
import DkLaw.D.A20260028529

namespace DkLaw.C.A20200090830
open DkLaw

def extRefs_A20180021929_0 : List ExtParaRef := [⟨"§ 15", "A20180021929", "27", 0⟩]
def expectedExtFaults_A20180021929_0 : List ParaFault := []
theorem ext_verified_A20180021929_0 : checkExtParaRefsTo DkLaw.D.A20180021929.law extRefs_A20180021929_0 = expectedExtFaults_A20180021929_0 := by decide +kernel

def extRefs_A20210068629_0 : List ExtParaRef := [⟨"§ 27, stk. 1", "A20210068629", "10", 0⟩]
def expectedExtFaults_A20210068629_0 : List ParaFault := []
theorem ext_verified_A20210068629_0 : checkExtParaRefsTo DkLaw.D.A20210068629.law extRefs_A20210068629_0 = expectedExtFaults_A20210068629_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 28, stk. 1", "A20220034130", "84", 0⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20240005329_0 : List ExtParaRef := [⟨"§ 25, stk. 1", "A20240005329", "47", 1⟩]
def expectedExtFaults_A20240005329_0 : List ParaFault := []
theorem ext_verified_A20240005329_0 : checkExtParaRefsTo DkLaw.D.A20240005329.law extRefs_A20240005329_0 = expectedExtFaults_A20240005329_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20260028529", "1", 2⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.A20200090830
