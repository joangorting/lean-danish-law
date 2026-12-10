import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20160171530
import DkLaw.D.A20200014529
import DkLaw.D.A20250129829

namespace DkLaw.C.A20170098029
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20140043329", "12", 1⟩, ⟨"§ 2, stk. 3", "A20140043329", "14", 1⟩, ⟨"§ 2, stk. 3", "A20140043329", "15", 1⟩, ⟨"§ 2, stk. 5", "A20140043329", "12", 1⟩, ⟨"§ 2, stk. 6", "A20140043329", "15", 1⟩, ⟨"§ 4, stk. 1", "A20140043329", "16", 2⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 4 a", "A20160171530", "3", 1⟩, ⟨"§ 4 b, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 4 b, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 4 b, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20200014529", "1", 0⟩, ⟨"§ 2, stk. 3", "A20200014529", "2", 0⟩, ⟨"§ 2, stk. 3", "A20200014529", "7", 0⟩, ⟨"§ 2, stk. 3", "A20200014529", "10", 0⟩, ⟨"§ 2, stk. 3", "A20200014529", "12", 1⟩, ⟨"§ 2, stk. 3", "A20200014529", "13", 1⟩, ⟨"§ 2, stk. 3", "A20200014529", "2", 1⟩, ⟨"§ 2, stk. 4", "A20200014529", "10", 1⟩, ⟨"§ 2, stk. 5", "A20200014529", "10", 0⟩, ⟨"§ 2, stk. 5", "A20200014529", "12", 1⟩, ⟨"§ 2, stk. 5", "A20200014529", "13", 1⟩, ⟨"§ 2, stk. 6", "A20200014529", "13", 1⟩, ⟨"§ 4, stk. 1", "A20200014529", "16", 1⟩, ⟨"§ 4, stk. 1", "A20200014529", "16", 2⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 5 a, stk. 2", "A20250129829", "41 b", 2⟩, ⟨"§ 5 a, stk. 2", "A20250129829", "41 b", 3⟩, ⟨"§ 5 a, stk. 2", "A20250129829", "41 e", 0⟩, ⟨"§ 5 a, stk. 2", "A20250129829", "41 e", 4⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20170098029
