import DkLaw.Basic
import DkLaw.D.A20200014529
import DkLaw.D.A20210143630
import DkLaw.D.A20240116229
import DkLaw.D.A20250020629
import DkLaw.D.A20250033129
import DkLaw.D.A20250129429
import DkLaw.D.A20260040229
import DkLaw.D.A20260043229
import DkLaw.D.A20260044529
import DkLaw.D.A20260046329
import DkLaw.D.A20260046829

namespace DkLaw.C.A20260046429
open DkLaw

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 234, stk. 4", "A20200014529", "30", 0⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20210143630_0 : List ExtParaRef := [⟨"§ 58, stk. 1", "A20210143630", "2", 0⟩]
def expectedExtFaults_A20210143630_0 : List ParaFault := []
theorem ext_verified_A20210143630_0 : checkExtParaRefsTo DkLaw.D.A20210143630.law extRefs_A20210143630_0 = expectedExtFaults_A20210143630_0 := by decide +kernel

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 167, stk. 1", "A20240116229", "70", 1⟩, ⟨"§ 167, stk. 1", "A20240116229", "72", 2⟩, ⟨"§ 199, stk. 3", "A20240116229", "2", 0⟩, ⟨"§ 202, stk. 2", "A20240116229", "70", 0⟩, ⟨"§ 202, stk. 2", "A20240116229", "72", 0⟩, ⟨"§ 204, stk. 3", "A20240116229", "74", 0⟩, ⟨"§ 207, stk. 1", "A20240116229", "1", 0⟩, ⟨"§ 207, stk. 2", "A20240116229", "1", 0⟩, ⟨"§ 208, stk. 1", "A20240116229", "42", 3⟩, ⟨"§ 208, stk. 1", "A20240116229", "42", 4⟩, ⟨"§ 208, stk. 2", "A20240116229", "69", 0⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 211, stk. 2", "A20250020629", "32", 3⟩, ⟨"§ 211, stk. 2", "A20250020629", "32", 6⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 34, stk. 3", "A20250033129", "92", 0⟩, ⟨"§ 35, stk. 3", "A20250033129", "92", 0⟩, ⟨"§ 210 g, stk. 2", "A20250033129", "94", 0⟩, ⟨"§ 210 g, stk. 2", "A20250033129", "98", 0⟩, ⟨"§ 210 g, stk. 2", "A20250033129", "99", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 224, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 224, stk. 1", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 29, stk. 4", "A20260040229", "99 c", 0⟩, ⟨"§ 29, stk. 4", "A20260040229", "128 a", 0⟩, ⟨"§ 213, stk. 4", "A20260040229", "161 a", 0⟩, ⟨"§ 213, stk. 7", "A20260040229", "156", 3⟩, ⟨"§ 224, stk. 1", "A20260040229", "213", 5⟩, ⟨"§ 224, stk. 3", "A20260040229", "213", 5⟩, ⟨"§ 225, stk. 1", "A20260040229", "213", 5⟩, ⟨"§ 229, stk. 1", "A20260040229", "213", 5⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := [⟨"§ 224, stk. 1", "A20260040229 § 213", "missing_para"⟩, ⟨"§ 224, stk. 3", "A20260040229 § 213", "missing_para"⟩, ⟨"§ 225, stk. 1", "A20260040229 § 213", "missing_para"⟩, ⟨"§ 229, stk. 1", "A20260040229 § 213", "missing_para"⟩]
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260043229", "30", 0⟩, ⟨"§ 2, stk. 1", "A20260043229", "31", 0⟩, ⟨"§ 2, stk. 1", "A20260043229", "1", 3⟩, ⟨"§ 2, stk. 1", "A20260043229", "33", 0⟩, ⟨"§ 6, stk. 1", "A20260043229", "10", 2⟩, ⟨"§ 6, stk. 1", "A20260043229", "30", 0⟩, ⟨"§ 6, stk. 1", "A20260043229", "31", 0⟩, ⟨"§ 6, stk. 2", "A20260043229", "10", 0⟩, ⟨"§ 7", "A20260043229", "10", 2⟩, ⟨"§ 50, stk. 1", "A20260043229", "5", 3⟩, ⟨"§ 51, stk. 1", "A20260043229", "5", 3⟩, ⟨"§ 52, stk. 4", "A20260043229", "7", 0⟩, ⟨"§ 52, stk. 4", "A20260043229", "11", 0⟩, ⟨"§ 53", "A20260043229", "5", 3⟩, ⟨"§ 74, stk. 1", "A20260043229", "30", 0⟩, ⟨"§ 74, stk. 1", "A20260043229", "31", 0⟩, ⟨"§ 91", "A20260043229", "30", 0⟩, ⟨"§ 91", "A20260043229", "31", 0⟩, ⟨"§ 94", "A20260043229", "43", 2⟩, ⟨"§ 175", "A20260043229", "30", 0⟩, ⟨"§ 175", "A20260043229", "31", 0⟩, ⟨"§ 180 g, stk. 3", "A20260043229", "333", 3⟩, ⟨"§ 180 h", "A20260043229", "333", 3⟩, ⟨"§ 191, stk. 2", "A20260043229", "1", 3⟩, ⟨"§ 191, stk. 2", "A20260043229", "33", 0⟩, ⟨"§ 200, stk. 1", "A20260043229", "117", 1⟩, ⟨"§ 211, stk. 4", "A20260043229", "345", 0⟩, ⟨"§ 213, stk. 1", "A20260043229", "183", 0⟩, ⟨"§ 213, stk. 1", "A20260043229", "193 a", 0⟩, ⟨"§ 213, stk. 2", "A20260043229", "196", 0⟩, ⟨"§ 213, stk. 4", "A20260043229", "197", 0⟩, ⟨"§ 261, stk. 3", "A20260043229", "176", 2⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 52, stk. 4", "A20260043229 § 11", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 213, stk. 1", "A20260044529", "82", 0⟩, ⟨"§ 213, stk. 1", "A20260044529", "92", 0⟩, ⟨"§ 213, stk. 2", "A20260044529", "95", 0⟩, ⟨"§ 213, stk. 4", "A20260044529", "96", 0⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

def extRefs_A20260046329_0 : List ExtParaRef := [⟨"§ 52, stk. 4", "A20260046329", "2", 0⟩]
def expectedExtFaults_A20260046329_0 : List ParaFault := []
theorem ext_verified_A20260046329_0 : checkExtParaRefsTo DkLaw.D.A20260046329.law extRefs_A20260046329_0 = expectedExtFaults_A20260046329_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260046829", "11", 2⟩, ⟨"§ 7", "A20260046829", "11", 2⟩, ⟨"§ 7", "A20260046829", "95", 0⟩, ⟨"§ 213, stk. 1", "A20260046829", "131", 0⟩, ⟨"§ 213, stk. 2", "A20260046829", "131", 0⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

end DkLaw.C.A20260046429
