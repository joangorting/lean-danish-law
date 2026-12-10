import DkLaw.Basic
import DkLaw.D.A19970000429
import DkLaw.D.A20120010129
import DkLaw.D.A20140043329
import DkLaw.D.A20260080529
import DkLaw.D.A20260097029

namespace DkLaw.C.B20260996105
open DkLaw

def extRefs_A19970000429_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A19970000429", "2", 4⟩]
def expectedExtFaults_A19970000429_0 : List ParaFault := []
theorem ext_verified_A19970000429_0 : checkExtParaRefsTo DkLaw.D.A19970000429.law extRefs_A19970000429_0 = expectedExtFaults_A19970000429_0 := by decide +kernel

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20120010129", "17", 1⟩, ⟨"§ 5, stk. 1", "A20120010129", "17", 2⟩, ⟨"§ 6", "A20120010129", "8", 0⟩, ⟨"§ 7, stk. 2", "A20120010129", "18", 3⟩, ⟨"§ 10, stk. 1", "A20120010129", "8", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20140043329", "3", 1⟩, ⟨"§ 2, stk. 3", "A20140043329", "3", 3⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20260080529", "119 a", 1⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20260996105
