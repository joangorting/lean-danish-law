import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20240005329
import DkLaw.D.A20240092329
import DkLaw.D.A20240092729
import DkLaw.D.A20250024529

namespace DkLaw.C.A20230069029
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 60, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 60, stk. 2", "A20160171530", "3", 1⟩, ⟨"§ 63, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 63, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 63, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20240005329_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20240005329", "2", 1⟩]
def expectedExtFaults_A20240005329_0 : List ParaFault := []
theorem ext_verified_A20240005329_0 : checkExtParaRefsTo DkLaw.D.A20240005329.law extRefs_A20240005329_0 = expectedExtFaults_A20240005329_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 59 a", "A20240092329", "7", 0⟩, ⟨"§ 59 a", "A20240092329", "10", 0⟩, ⟨"§ 59 a", "A20240092329", "11", 0⟩, ⟨"§ 59 h", "A20240092329", "52", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 17, stk. 2", "A20240092729", "3", 0⟩, ⟨"§ 17, stk. 2", "A20240092729", "8", 0⟩, ⟨"§ 17, stk. 2", "A20240092729", "15", 0⟩, ⟨"§ 17, stk. 2", "A20240092729", "18", 0⟩, ⟨"§ 23, stk. 2", "A20240092729", "39", 1⟩, ⟨"§ 23, stk. 2", "A20240092729", "39", 2⟩, ⟨"§ 23, stk. 2", "A20240092729", "39", 4⟩, ⟨"§ 23, stk. 2", "A20240092729", "43", 0⟩, ⟨"§ 23, stk. 2", "A20240092729", "44", 1⟩, ⟨"§ 23, stk. 2", "A20240092729", "44", 3⟩, ⟨"§ 23, stk. 2", "A20240092729", "44", 4⟩, ⟨"§ 23, stk. 2", "A20240092729", "45", 0⟩, ⟨"§ 23, stk. 2", "A20240092729", "47", 0⟩, ⟨"§ 23, stk. 2", "A20240092729", "49", 2⟩, ⟨"§ 24, stk. 3", "A20240092729", "39", 1⟩, ⟨"§ 24, stk. 3", "A20240092729", "39", 2⟩, ⟨"§ 24, stk. 3", "A20240092729", "39", 4⟩, ⟨"§ 24, stk. 3", "A20240092729", "43", 0⟩, ⟨"§ 24, stk. 3", "A20240092729", "44", 1⟩, ⟨"§ 24, stk. 3", "A20240092729", "44", 3⟩, ⟨"§ 24, stk. 3", "A20240092729", "44", 4⟩, ⟨"§ 24, stk. 3", "A20240092729", "45", 0⟩, ⟨"§ 24, stk. 3", "A20240092729", "47", 0⟩, ⟨"§ 24, stk. 3", "A20240092729", "49", 2⟩, ⟨"§ 28, stk. 1", "A20240092729", "3", 0⟩, ⟨"§ 28, stk. 2", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20250024529_0 : List ExtParaRef := [⟨"§ 39 a, stk. 1", "A20250024529", "3", 0⟩, ⟨"§ 39 a, stk. 1", "A20250024529", "3", 8⟩, ⟨"§ 39 a, stk. 1", "A20250024529", "3 a", 0⟩, ⟨"§ 39 a, stk. 1", "A20250024529", "5", 5⟩, ⟨"§ 39 a, stk. 2", "A20250024529", "3", 0⟩, ⟨"§ 39 a, stk. 2", "A20250024529", "3 a", 0⟩, ⟨"§ 63 a", "A20250024529", "3", 0⟩, ⟨"§ 63 a", "A20250024529", "3 a", 0⟩, ⟨"§ 63 a", "A20250024529", "18", 0⟩, ⟨"§ 63 a", "A20250024529", "18 a", 0⟩]
def expectedExtFaults_A20250024529_0 : List ParaFault := []
theorem ext_verified_A20250024529_0 : checkExtParaRefsTo DkLaw.D.A20250024529.law extRefs_A20250024529_0 = expectedExtFaults_A20250024529_0 := by decide +kernel

end DkLaw.C.A20230069029
