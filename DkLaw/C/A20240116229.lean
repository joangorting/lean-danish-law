import DkLaw.Basic
import DkLaw.D.A20210180729
import DkLaw.D.A20240001229
import DkLaw.D.A20250020629
import DkLaw.D.A20250033129
import DkLaw.D.A20250129829
import DkLaw.D.A20260028529
import DkLaw.D.A20260040229

namespace DkLaw.C.A20240116229
open DkLaw

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20210180729", "69", 0⟩, ⟨"§ 1, stk. 1", "A20210180729", "72", 0⟩, ⟨"§ 35, stk. 2", "A20210180729", "27", 0⟩, ⟨"§ 35, stk. 2", "A20210180729", "28", 0⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 98", "A20240001229", "2", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 13 b, stk. 1", "A20250020629", "3", 0⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 157, stk. 2", "A20250033129", "10", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 104 d, stk. 2", "A20250129829", "178", 0⟩, ⟨"§ 141, stk. 3", "A20250129829", "477 e", 2⟩, ⟨"§ 163", "A20250129829", "325", 0⟩, ⟨"§ 207, stk. 2", "A20250129829", "523", 2⟩, ⟨"§ 207, stk. 2", "A20250129829", "523", 3⟩, ⟨"§ 207, stk. 2", "A20250129829", "523", 4⟩, ⟨"§ 219, stk. 2", "A20250129829", "325", 0⟩, ⟨"§ 248, stk. 2", "A20250129829", "389", 2⟩, ⟨"§ 248, stk. 3", "A20250129829", "391", 1⟩, ⟨"§ 250, stk. 2", "A20250129829", "372", 2⟩, ⟨"§ 252, stk. 2", "A20250129829", "369", 2⟩, ⟨"§ 252, stk. 2", "A20250129829", "391", 1⟩, ⟨"§ 254", "A20250129829", "371", 1⟩, ⟨"§ 254", "A20250129829", "392", 3⟩, ⟨"§ 254", "A20250129829", "392", 4⟩, ⟨"§ 254", "A20250129829", "392", 5⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 11 b, stk. 3", "A20260028529", "47 c", 0⟩, ⟨"§ 11 b, stk. 3", "A20260028529", "47 d", 0⟩, ⟨"§ 12 c, stk. 4", "A20260028529", "47 c", 3⟩, ⟨"§ 12 c, stk. 4", "A20260028529", "47 d", 0⟩, ⟨"§ 12 d, stk. 1", "A20260028529", "47 c", 0⟩, ⟨"§ 12 e, stk. 1", "A20260028529", "42 i", 0⟩, ⟨"§ 12 e, stk. 1", "A20260028529", "37", 0⟩, ⟨"§ 12 e, stk. 1", "A20260028529", "42 j", 8⟩, ⟨"§ 27, stk. 3", "A20260028529", "47 c", 0⟩, ⟨"§ 70, stk. 1", "A20260028529", "47 d", 0⟩, ⟨"§ 70, stk. 3", "A20260028529", "47 c", 0⟩, ⟨"§ 70 a", "A20260028529", "47 c", 0⟩, ⟨"§ 91, stk. 3", "A20260028529", "47 c", 3⟩, ⟨"§ 91, stk. 3", "A20260028529", "47 d", 0⟩, ⟨"§ 124, stk. 1", "A20260028529", "47 c", 0⟩, ⟨"§ 124, stk. 1", "A20260028529", "47 d", 0⟩, ⟨"§ 208, stk. 5", "A20260028529", "47 c", 0⟩, ⟨"§ 208, stk. 5", "A20260028529", "47 d", 0⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 2 a", "A20260040229", "7", 1⟩, ⟨"§ 2 a", "A20260040229", "22 a", 1⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.A20240116229
