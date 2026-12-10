import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20230069029
import DkLaw.D.A20230105129
import DkLaw.D.A20240057229
import DkLaw.D.A20240092329
import DkLaw.D.A20250024529

namespace DkLaw.C.A20240092729
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 33, stk. 2", "A20160171530", "3", 1⟩, ⟨"§ 78, stk. 5", "A20160171530", "3", 1⟩, ⟨"§ 78, stk. 6", "A20160171530", "3", 1⟩, ⟨"§ 78, stk. 7", "A20160171530", "3", 1⟩, ⟨"§ 87, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 87, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 87, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 19 b, stk. 3", "A20230069029", "28", 0⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

def extRefs_A20230105129_0 : List ExtParaRef := [⟨"§ 59, stk. 1", "A20230105129", "13", 0⟩, ⟨"§ 59, stk. 1", "A20230105129", "17", 0⟩]
def expectedExtFaults_A20230105129_0 : List ParaFault := []
theorem ext_verified_A20230105129_0 : checkExtParaRefsTo DkLaw.D.A20230105129.law extRefs_A20230105129_0 = expectedExtFaults_A20230105129_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 17, stk. 2", "A20240057229", "35", 1⟩, ⟨"§ 17, stk. 2", "A20240057229", "36", 1⟩, ⟨"§ 17, stk. 2", "A20240057229", "36", 2⟩, ⟨"§ 17, stk. 4", "A20240057229", "36", 0⟩, ⟨"§ 17, stk. 4", "A20240057229", "36", 1⟩, ⟨"§ 65 a, stk. 1", "A20240057229", "4 a", 0⟩, ⟨"§ 65 a, stk. 1", "A20240057229", "5", 0⟩, ⟨"§ 65 a, stk. 2", "A20240057229", "4 a", 0⟩, ⟨"§ 65 a, stk. 2", "A20240057229", "5", 0⟩, ⟨"§ 65 a, stk. 3", "A20240057229", "4 a", 0⟩, ⟨"§ 65 a, stk. 3", "A20240057229", "5", 0⟩, ⟨"§ 65 a, stk. 4", "A20240057229", "5 b", 9⟩, ⟨"§ 65 a, stk. 5", "A20240057229", "5 b", 9⟩, ⟨"§ 65 b, stk. 9", "A20240057229", "5 b", 10⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 77", "A20240092329", "7", 0⟩, ⟨"§ 77", "A20240092329", "10", 0⟩, ⟨"§ 77", "A20240092329", "11", 0⟩, ⟨"§ 77 g, stk. 4", "A20240092329", "52", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

def extRefs_A20250024529_0 : List ExtParaRef := [⟨"§ 50 a", "A20250024529", "3", 0⟩, ⟨"§ 51, stk. 3", "A20250024529", "3", 0⟩]
def expectedExtFaults_A20250024529_0 : List ParaFault := []
theorem ext_verified_A20250024529_0 : checkExtParaRefsTo DkLaw.D.A20250024529.law extRefs_A20250024529_0 = expectedExtFaults_A20250024529_0 := by decide +kernel

end DkLaw.C.A20240092729
