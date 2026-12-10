import DkLaw.Basic
import DkLaw.D.A20160117829
import DkLaw.D.A20230038629
import DkLaw.D.A20240057229

namespace DkLaw.C.A20210042029
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20160117829", "8", 1⟩, ⟨"§ 2, stk. 6", "A20160117829", "16", 1⟩, ⟨"§ 10, stk. 5", "A20160117829", "16", 1⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_A20230038629_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20230038629", "19", 0⟩, ⟨"§ 12, stk. 3", "A20230038629", "19", 0⟩]
def expectedExtFaults_A20230038629_0 : List ParaFault := []
theorem ext_verified_A20230038629_0 : checkExtParaRefsTo DkLaw.D.A20230038629.law extRefs_A20230038629_0 = expectedExtFaults_A20230038629_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 2, stk. 6", "A20240057229", "35", 1⟩, ⟨"§ 2, stk. 6", "A20240057229", "35", 4⟩, ⟨"§ 10, stk. 5", "A20240057229", "35", 1⟩, ⟨"§ 10, stk. 5", "A20240057229", "35", 4⟩, ⟨"§ 22, stk. 1", "A20240057229", "58", 0⟩, ⟨"§ 22, stk. 5", "A20240057229", "59", 0⟩, ⟨"§ 22, stk. 5", "A20240057229", "60", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.A20210042029
