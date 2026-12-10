import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20200014529
import DkLaw.D.A20230151029
import DkLaw.D.A20240057229
import DkLaw.D.A20250068129

namespace DkLaw.C.B20250108505
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20140043329", "1", 1⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20200014529", "2", 0⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20230151029_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20230151029", "2", 1⟩, ⟨"§ 2, stk. 2", "A20230151029", "4", 1⟩, ⟨"§ 2, stk. 2", "A20230151029", "17", 0⟩, ⟨"§ 2, stk. 2", "A20230151029", "21 a", 0⟩, ⟨"§ 2, stk. 2", "A20230151029", "19 a", 0⟩, ⟨"§ 2, stk. 2", "A20230151029", "21", 0⟩]
def expectedExtFaults_A20230151029_0 : List ParaFault := []
theorem ext_verified_A20230151029_0 : checkExtParaRefsTo DkLaw.D.A20230151029.law extRefs_A20230151029_0 = expectedExtFaults_A20230151029_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240057229", "34", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250068129", "60 a", 6⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

end DkLaw.C.B20250108505
