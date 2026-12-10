import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20160171530
import DkLaw.D.A20190112129
import DkLaw.D.A20240092329
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20230020529
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 115, stk. 1", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 110 a, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 110 a, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 110 a, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 110 a, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"§ 117 a", "A20190112129", "9", 0⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := []
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 10 a", "A20240092329", "7", 0⟩, ⟨"§ 10 a", "A20240092329", "10", 0⟩, ⟨"§ 10 a", "A20240092329", "11", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 130, stk. 3", "A20250129429", "289", 0⟩, ⟨"§ 130, stk. 8", "A20250129429", "6", 0⟩, ⟨"§ 130, stk. 8", "A20250129429", "9", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 59 a, stk. 3", "A20250129829", "831", 1⟩, ⟨"§ 133, stk. 2", "A20250129829", "832", 2⟩, ⟨"§ 134", "A20250129829", "752", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20230020529
