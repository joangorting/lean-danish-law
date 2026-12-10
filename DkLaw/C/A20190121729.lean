import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20170012629
import DkLaw.D.A20240043529
import DkLaw.D.A20240092329
import DkLaw.D.A20250024529
import DkLaw.D.A20250124329

namespace DkLaw.C.A20190121729
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 80, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 80, stk. 2", "A20160171530", "3", 1⟩, ⟨"§ 82, stk. 1", "A20160171530", "21", 2⟩, ⟨"§ 82, stk. 1", "A20160171530", "21", 3⟩, ⟨"§ 82, stk. 1", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20170012629_0 : List ExtParaRef := [⟨"§ 69, stk. 1", "A20170012629", "7", 1⟩]
def expectedExtFaults_A20170012629_0 : List ParaFault := []
theorem ext_verified_A20170012629_0 : checkExtParaRefsTo DkLaw.D.A20170012629.law extRefs_A20170012629_0 = expectedExtFaults_A20170012629_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 22, stk. 2", "A20240043529", "105", 0⟩, ⟨"§ 22, stk. 2", "A20240043529", "106", 0⟩, ⟨"§ 24, stk. 3", "A20240043529", "105", 0⟩, ⟨"§ 24, stk. 3", "A20240043529", "106", 0⟩, ⟨"§ 31, stk. 2", "A20240043529", "105", 0⟩, ⟨"§ 31, stk. 2", "A20240043529", "106", 0⟩, ⟨"§ 35, stk. 3", "A20240043529", "105", 0⟩, ⟨"§ 35, stk. 3", "A20240043529", "106", 0⟩, ⟨"§ 41", "A20240043529", "105", 0⟩, ⟨"§ 41", "A20240043529", "106", 0⟩, ⟨"§ 63", "A20240043529", "105", 0⟩, ⟨"§ 63", "A20240043529", "106", 0⟩, ⟨"§ 65, stk. 2", "A20240043529", "105", 0⟩, ⟨"§ 65, stk. 2", "A20240043529", "106", 0⟩, ⟨"§ 67, stk. 2", "A20240043529", "105", 0⟩, ⟨"§ 67, stk. 2", "A20240043529", "106", 0⟩, ⟨"§ 68, stk. 4", "A20240043529", "105", 0⟩, ⟨"§ 68, stk. 4", "A20240043529", "106", 0⟩, ⟨"§ 71", "A20240043529", "98", 0⟩, ⟨"§ 71", "A20240043529", "100", 0⟩, ⟨"§ 71", "A20240043529", "102", 0⟩, ⟨"§ 72, stk. 1", "A20240043529", "105", 0⟩, ⟨"§ 72, stk. 1", "A20240043529", "106", 0⟩, ⟨"§ 73, stk. 1", "A20240043529", "105", 0⟩, ⟨"§ 73, stk. 1", "A20240043529", "106", 0⟩, ⟨"§ 73, stk. 1", "A20240043529", "123", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 60 a", "A20240092329", "7", 0⟩, ⟨"§ 60 a", "A20240092329", "11", 0⟩, ⟨"§ 60 b, stk. 3", "A20240092329", "7", 0⟩, ⟨"§ 60 b, stk. 3", "A20240092329", "10", 0⟩, ⟨"§ 60 b, stk. 3", "A20240092329", "11", 0⟩, ⟨"§ 60 i, stk. 4", "A20240092329", "52", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

def extRefs_A20250024529_0 : List ExtParaRef := [⟨"§ 7 b, stk. 1", "A20250024529", "3", 0⟩, ⟨"§ 7 b, stk. 1", "A20250024529", "3", 5⟩]
def expectedExtFaults_A20250024529_0 : List ParaFault := []
theorem ext_verified_A20250024529_0 : checkExtParaRefsTo DkLaw.D.A20250024529.law extRefs_A20250024529_0 = expectedExtFaults_A20250024529_0 := by decide +kernel

def extRefs_A20250124329_0 : List ExtParaRef := [⟨"§ 24, stk. 4", "A20250124329", "1", 5⟩, ⟨"§ 24, stk. 4", "A20250124329", "1", 6⟩, ⟨"§ 31, stk. 3", "A20250124329", "1", 5⟩, ⟨"§ 31, stk. 3", "A20250124329", "1", 6⟩, ⟨"§ 35, stk. 4", "A20250124329", "1", 5⟩, ⟨"§ 35, stk. 4", "A20250124329", "1", 6⟩]
def expectedExtFaults_A20250124329_0 : List ParaFault := []
theorem ext_verified_A20250124329_0 : checkExtParaRefsTo DkLaw.D.A20250124329.law extRefs_A20250124329_0 = expectedExtFaults_A20250124329_0 := by decide +kernel

end DkLaw.C.A20190121729
