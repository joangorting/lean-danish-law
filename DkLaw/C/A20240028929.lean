import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20140091429
import DkLaw.D.A20200014529
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20240028929
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 41, stk. 6", "A20140043329", "1", 1⟩, ⟨"§ 41, stk. 6", "A20140043329", "1", 2⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20140091429_0 : List ExtParaRef := [⟨"§ 3, stk. 5", "A20140091429", "1", 0⟩, ⟨"§ 3, stk. 6", "A20140091429", "1", 0⟩]
def expectedExtFaults_A20140091429_0 : List ParaFault := []
theorem ext_verified_A20140091429_0 : checkExtParaRefsTo DkLaw.D.A20140091429.law extRefs_A20140091429_0 = expectedExtFaults_A20140091429_0 := by decide +kernel

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 22, stk. 3", "A20200014529", "19", 0⟩, ⟨"§ 22, stk. 3", "A20200014529", "29", 0⟩, ⟨"§ 22, stk. 3", "A20200014529", "35", 0⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 41, stk. 6", "A20250129429", "27", 2⟩, ⟨"§ 43", "A20250129429", "79", 3⟩, ⟨"§ 43", "A20250129429", "79", 4⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 22, stk. 7", "A20250129829", "22", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20240028929
